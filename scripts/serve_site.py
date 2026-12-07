#!/usr/bin/env python3
"""Build and serve the proof library on the WSL loopback interface."""

import argparse
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from io import BytesIO
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory
from threading import BoundedSemaphore
from urllib.parse import urlsplit

from build_site import OUTPUT, ROOT, TOOLS, trace_steps

MAX_REQUEST = 256 * 1024
WORKERS = BoundedSemaphore(2)
FONT_DIR = "/usr/share/fonts/truetype/dejavu"


def run_lean(proof, declaration, step, language):
    slug = proof["id"]
    source = ROOT / "CryptoLean" / slug / "Proof.lean"
    env = os.environ.copy()
    env["PATH"] = str(TOOLS / "lean-4.19.0" / "bin") + os.pathsep + env["PATH"]
    lean = ["lake", "env", "lean"]

    def run(arguments):
        return subprocess.run(lean + arguments, cwd=ROOT, env=env, text=True,
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=45)

    def output(process):
        details = "\n".join(part.strip() for part in (process.stdout, process.stderr) if part.strip())
        return {"ok": process.returncode == 0, "output": details}

    if declaration is None:
        return output(run([str(source.with_name(f"Proof_{language}.lean").relative_to(ROOT))]))
    theorem = next((item for item in proof["theorems"] if item["name"] == declaration), None)
    if not theorem:
        raise ValueError("declaration")
    if step is None:
        # Insert #check in the original namespace, where private declarations are still in scope.
        lines = ["\n" if line.startswith("#print axioms ") else line
                 for line in source.read_text().splitlines(keepends=True)]
        lines.insert(theorem["endLine"], f"\n#check {theorem['name']}\n#print axioms {theorem['name']}\n")
        with TemporaryDirectory(prefix="cryptolean-", dir=ROOT / "build") as work:
            check = Path(work) / "Check.lean"
            check.write_text("".join(lines))
            return output(run([str(check)]))
    if type(step) is not int or not 0 <= step < len(theorem["steps"]):
        raise ValueError("step")

    rel = str(source.relative_to(ROOT))
    result = run(["--run", "scripts/ProofTrace.lean", rel])
    if result.returncode:
        return output(result)
    entries = trace_steps(source.read_text(), json.loads(result.stdout)[rel])
    current = next(item for item in entries if item["name"] == declaration)
    if current["steps"] != theorem["steps"]:
        return {"ok": False, "error": "stale"}
    return {"ok": True, "step": current["steps"][step]}


def render_pdf(title, body):
    from reportlab.lib.pagesizes import A4
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont
    from reportlab.pdfgen.canvas import Canvas
    from reportlab.lib.utils import simpleSplit

    pdfmetrics.registerFont(TTFont("LibraryText", f"{FONT_DIR}/DejaVuSans.ttf"))
    pdfmetrics.registerFont(TTFont("LibraryMono", f"{FONT_DIR}/DejaVuSansMono.ttf"))
    stream = BytesIO()
    canvas = Canvas(stream, pagesize=A4)
    canvas.setTitle(title)
    width, height = A4
    margin = 44
    line_height = 13
    font_size = 8.5
    line_width = int((width - 2 * margin) / pdfmetrics.stringWidth("m", "LibraryMono", font_size))

    def start_page():
        canvas.setFont("LibraryText", 9)
        canvas.setFillColorRGB(.22, .36, .18)
        canvas.drawString(margin, height - margin, "CryptoLean  /  COMP 443")
        canvas.drawRightString(width - margin, margin - 10, str(canvas.getPageNumber()))
        canvas.setFillColorRGB(.08, .12, .07)
        canvas.setFont("LibraryMono", font_size)
        return height - margin - 32

    y = start_page()
    canvas.setFont("LibraryText", 17)
    for line in simpleSplit(title, "LibraryText", 17, width - 2 * margin):
        canvas.drawString(margin, y, line)
        y -= 23
    y -= 8
    canvas.setFont("LibraryMono", font_size)
    for line in body.expandtabs(4).splitlines():
        # Preserve spaces in Lean code and wrap long lines within the page.
        for chunk in (line[i:i + line_width] for i in (range(0, len(line), line_width) if line else (0,))):
            if y < margin:
                canvas.showPage()
                y = start_page()
            canvas.drawString(margin, y, chunk)
            y -= line_height
    canvas.save()
    return stream.getvalue()


class LibraryHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(OUTPUT), **kwargs)

    def send_data(self, data, content_type, status=200, filename=None):
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        if filename:
            self.send_header("Content-Disposition", f'inline; filename="{filename}"')
        self.end_headers()
        self.wfile.write(data)

    def send_json(self, value, status=200):
        self.send_data(json.dumps(value, ensure_ascii=False).encode(), "application/json", status)

    def do_POST(self):
        endpoint = urlsplit(self.path).path
        if endpoint not in ("/api/lean", "/api/pdf"):
            self.send_error(404)
            return
        host = self.headers.get("Host")
        port = self.server.server_port
        if host not in (f"127.0.0.1:{port}", f"localhost:{port}"):
            self.send_json({"error": "origin"}, 403)
            return
        if self.headers.get("Origin") not in (None, f"http://{host}"):
            self.send_json({"error": "origin"}, 403)
            return
        try:
            size = int(self.headers.get("Content-Length", "0"))
            if self.headers.get_content_type() != "application/json" or not 0 < size <= MAX_REQUEST:
                raise ValueError("request")
            payload = json.loads(self.rfile.read(size))
            if not isinstance(payload, dict):
                raise ValueError("request")
        except (ValueError, UnicodeError):
            self.send_json({"error": "request"}, 400)
            return
        if not WORKERS.acquire(blocking=False):
            self.send_json({"error": "busy"}, 503)
            return
        try:
            if endpoint == "/api/lean":
                slug, lang = payload.get("id"), payload.get("lang")
                if not isinstance(slug, str) or slug not in self.server.proofs or lang not in ("tr", "en"):
                    raise ValueError("proof")
                result = run_lean(self.server.proofs[slug], payload.get("declaration"), payload.get("step"), lang)
                self.send_json(result)
            else:
                title, body = payload.get("title"), payload.get("body")
                if not isinstance(title, str) or not 0 < len(title) <= 200 or not isinstance(body, str) or not body.strip():
                    raise ValueError("document")
                filename = re.sub(r"[^a-zA-Z0-9_-]+", "-", payload.get("name", "") if isinstance(payload.get("name"), str) else "").strip("-")
                self.send_data(render_pdf(title, body), "application/pdf", filename=f"{filename[:80] or 'cryptolean'}.pdf")
        except ValueError:
            self.send_json({"error": "request"}, 400)
        except subprocess.TimeoutExpired:
            self.send_json({"error": "timeout"}, 504)
        except ImportError:
            self.send_json({"error": "pdfDependency"}, 503)
        except OSError:
            self.send_json({"error": "localError"}, 503)
        finally:
            WORKERS.release()


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--port", type=int, default=8765)
    cli.add_argument("--no-rebuild", action="store_true")
    args = cli.parse_args()
    if not args.no_rebuild:
        subprocess.run([sys.executable, "scripts/build_site.py"], cwd=ROOT, check=True)
    if not (OUTPUT / "index.html").is_file():
        cli.error("Build the local site before starting with --no-rebuild.")
    catalog = (OUTPUT / "catalog.js").read_text().split(" = ", 1)[1].removesuffix(";\n")
    with ThreadingHTTPServer(("127.0.0.1", args.port), LibraryHandler) as server:
        server.proofs = {proof["id"]: proof for proof in json.loads(catalog)["proofs"]}
        print(f"http://127.0.0.1:{server.server_port}/", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
