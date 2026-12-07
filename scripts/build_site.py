#!/usr/bin/env python3
"""Assemble the local static library from the verified repository artifacts."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import unicodedata

from localization import LANGUAGES, ROOT, SECTION, SOURCE, read_table, sources_en, write_if_changed

SITE = ROOT / "site"
OUTPUT = ROOT / "build" / "site"
CACHE = ROOT / "build" / "site-traces"
TOOLS = ROOT / ".tools"
KATEX = next((package for package in (
    TOOLS / "site-deps" / "node_modules" / "katex",
    SITE / "node_modules" / "katex",
) if (package / "dist" / "katex.min.js").is_file()), None)
THEOREM = re.compile(r"^(?:@\[[^\n]*\] )?(?:private )?(?:theorem|lemma) (\w+)", re.M)
ID = re.compile(r"\b[LW]\d{2}\.\d{2}\b")
PARAGRAPH = re.compile(r"\\paragraph\{([^}]+)\}\s*")
AXIOMS = re.compile(r"^\\item \\lean\{([^}]+)\} — (.+)$", re.M)
GROUPS = {
    "01": ("Klasik şifreler ve olasılık", "Classical ciphers and probability", "01 / BASICS"),
    "02": ("Kusursuz gizlilik", "Perfect secrecy", "02 / OTP"),
    "03": ("Simetrik şifreleme", "Symmetric encryption", "03 / CPA"),
    "04": ("MAC ve özetleme", "MAC and hashing", "04 / MAC"),
    "06": ("Tek yönlülük ve indirgemeler", "One-wayness and reductions", "06 / OWF"),
    "07": ("Sayı teorisi", "Number theory", "07 / CRT"),
    "08": ("Modüler üsler ve zorluk", "Modular powers and hardness", "08 / DLOG"),
    "09": ("Açık anahtar kriptografisi", "Public-key cryptography", "09 / PKE"),
    "13": ("Rastgele oracle ve ileri şifreler", "Random oracles and advanced ciphers", "13 / ROM"),
    "14": ("Bilineer eşlemeler", "Bilinear maps", "14 / PAIR"),
}
MASTERS = {"tr": "TopluRapor.pdf", "en": "CollectedReport_en.pdf"}
WEEKS = {
    "01": ("Week1.pdf", "Olasılık ve özel anahtarlı şifreleme", "Probability and private-key encryption"),
    "02": ("Week2.pdf", "Kusursuz gizlilik", "Perfect secrecy"),
    "03": ("Week3.pdf", "Hesaplamalı gizlilik", "Computational secrecy"),
    "04": ("Week4.pdf", "Sözderastgelelik ve CPA", "Pseudorandomness and CPA"),
    "05": ("Week5.pdf", "MAC, CCA ve özet fonksiyonları", "MACs, CCA, and hash functions"),
    "06": ("Week6.pdf", "Tek yönlülük ve indirgemeler", "One-wayness and reductions"),
    "07-08": ("Week7-8.pdf", "Sayı teorisi ve gruplar", "Number theory and groups"),
    "09": ("Week9.pdf", "Anahtar yönetimi ve değişimi", "Key management and exchange"),
    "10": ("Week10.pdf", "Açık anahtarlı şifreleme", "Public-key encryption"),
    "11": ("Week11.pdf", "İmzalar ve açık anahtar altyapısı", "Signatures and PKI"),
    "12": ("Week12.pdf", "Rastgele oracle modeli", "The random-oracle model"),
    "13": ("Week13.pdf", "Goldwasser–Micali, Rabin ve Paillier", "Goldwasser–Micali, Rabin, and Paillier"),
    "14": ("Week14.pdf", "Eliptik eğriler ve bilineer eşlemeler", "Elliptic curves and bilinear maps"),
}


def trace_steps(source, entries):
    """Map Lean's source ranges to named declarations and keep distinct user-facing states."""
    lines = source.splitlines()
    commands = {}
    for entry in entries:
        if entry.get("command"):
            line = entry["line"]
            commands[line] = max(commands.get(line, line), entry["endLine"])
    declarations = []
    for match in THEOREM.finditer(source):
        start = source.count("\n", 0, match.start()) + 1
        stop = next((last for first, last in commands.items() if first <= start <= last), None)
        if stop is None:
            stop = next((i for i in range(start, len(lines)) if lines[i] and not lines[i][0].isspace()), len(lines))
        declarations.append({"name": match[1], "line": start, "endLine": stop,
                             "code": "\n".join(lines[start - 1:stop]), "steps": []})
    seen = set()
    branches = {}
    rewrite = None
    rewrite_range = None
    for entry in entries:
        if entry.get("command"):
            continue
        kind = entry["kind"]
        if kind.startswith("Lean.Parser.Tactic.tacticSeq") or kind in {
            "by", "Lean.Parser.Term.byTactic", "Lean.cdot", "Lean.cdotTk", "«<;>»", "Lean.calcSteps",
        }:
            continue
        start, stop = entry["line"], entry["endLine"]
        if not 1 <= start <= stop <= len(lines):
            continue
        span = lines[start - 1:stop]
        span[-1] = span[-1][:entry["endColumn"]]
        span[0] = span[0][entry["column"]:]
        tactic = "\n".join(span).strip()
        if not tactic or tactic == "by" or (tactic.startswith("by\n")):
            continue
        before, after = entry["before"].strip(), entry["after"].strip()
        position = (start, entry["column"])
        finish = (stop, entry["endColumn"])
        fingerprint = (start, entry["column"], tactic, before, after)
        if fingerprint in seen:
            continue
        seen.add(fingerprint)
        owner = next((d for d in reversed(declarations) if d["line"] <= start <= d["endLine"]), None)
        if owner is None:
            continue
        step = {"line": start, "code": tactic, "kind": kind, "before": before, "after": after}
        if kind == "Lean.Parser.Tactic.rwSeq":
            step["rewrites"] = []
            rewrite, rewrite_range = step, (position, finish)
        elif kind in {"null", "«]»"}:
            if rewrite_range and rewrite_range[0] < position and finish <= rewrite_range[1]:
                if kind == "null":
                    step["code"] = tactic.removesuffix(",").rstrip()
                    rewrite["rewrites"].append(step)
                elif before != "no goals" and after == "no goals":
                    rewrite["reflexive"] = True
            continue
        elif kind in {"Lean.Parser.Tactic.induction", "Lean.Parser.Tactic.cases"}:
            # Lean can report both the whole branch block and the split into open goals.
            branch = branches.get(position)
            if branch is not None:
                if branch["after"] == "no goals" and after != "no goals":
                    branch.update(before=before, after=after)
                continue
            if any(line.lstrip().startswith("|") for line in tactic.splitlines()[1:]):
                step["code"] = tactic.splitlines()[0]
            branches[position] = step
        owner["steps"].append(step)
    return declarations


def folder_alias(title):
    ascii_title = unicodedata.normalize("NFKD", title.replace("’", "").replace("'", ""))
    return "-".join(re.findall(r"[a-z0-9]+", ascii_title.lower().encode("ascii", "ignore").decode()))


def gather_traces(proofs, skip):
    CACHE.mkdir(parents=True, exist_ok=True)
    if skip:
        return {}
    env = os.environ.copy()
    lean_bin = TOOLS / "lean-4.19.0" / "bin"
    if lean_bin.is_dir():
        env["PATH"] = str(lean_bin) + os.pathsep + env["PATH"]
    relative = {proof.relative_to(ROOT).as_posix(): proof for proof in proofs}
    inputs = [ROOT / "lean-toolchain", ROOT / "scripts" / "ProofTrace.lean"]
    inputs.extend(sorted((ROOT / "CryptoLean").rglob("Proof.lean")))
    inputs.extend(sorted((ROOT / "CryptoLean" / "Common").glob("*.lean")))
    digest = hashlib.sha256()
    for path in inputs:
        digest.update(str(path.relative_to(ROOT)).encode())
        digest.update(path.read_bytes())
    cache = CACHE / "proofs.json"
    key = digest.hexdigest()
    if cache.exists():
        saved = json.loads(cache.read_text())
        if saved.get("key") == key and set(saved.get("traces", {})) == set(relative):
            return saved["traces"]
    subprocess.run(["lake", "build"], cwd=ROOT, env=env, check=True)

    def collect(paths):
        cmd = ["lake", "env", "lean", "--run", "scripts/ProofTrace.lean", *paths]
        process = subprocess.run(cmd, cwd=ROOT, env=env, text=True, capture_output=True)
        if process.returncode:
            raise RuntimeError(f"{paths}: {process.stdout}\n{process.stderr}")
        return json.loads(process.stdout)

    workers = min(4, len(relative))
    batches = [list(relative)[i::workers] for i in range(workers)]
    traces = {}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for result in pool.map(collect, batches):
            traces.update(result)
    write_if_changed(cache, json.dumps({"key": key, "traces": traces}, ensure_ascii=False))
    return traces


def read_report(path):
    report = path.read_text()
    key, title = SECTION.search(report).groups()
    source = SOURCE.search(report)[1]
    headers = list(PARAGRAPH.finditer(report.partition("% BEGIN GENERATED VERIFICATION")[0]))
    body = report.partition("% BEGIN GENERATED VERIFICATION")[0]
    sections = [
        re.sub(r"\s+", " ", body[heading.end():headers[i + 1].start() if i + 1 < len(headers) else len(body)]).strip()
        for i, heading in enumerate(headers)
    ]
    if len(sections) != 3:
        raise ValueError(f"{path}: expected statement, proof and Lean discussion")
    axioms = {name: re.findall(r"\\lean\{([^}]+)\}", raw) for name, raw in AXIOMS.findall(report)}
    return key, {"title": title, "source": source, "sections": sections}, axioms


def inventory(proofs):
    translation = read_table("inventory_en.tsv")
    full = set(read_table("coverage.tsv"))
    result = []
    related = {}
    for proof in proofs:
        for key in set(ID.findall(proof["key"])):
            related.setdefault(key, []).append(proof["id"])
    raw = (ROOT / "docs" / "Envanter.md").read_text().split(
        "## Yerel ispatı bulunmayan veya yalnız dışarıya atıf yapılan sonuçlar", 1
    )[0]
    for line in raw.splitlines():
        if not re.match(r"\| [LW]\d{2}\.\d{2} \|", line):
            continue
        key, title, citation = [value.strip() for value in line.strip("|").split("|", 2)]
        links = related.get(key, [])
        status = "assumption" if key == "L08.05" else "verified" if key in full else "partial" if links else "open"
        if status == "verified" and not links:
            raise ValueError(f"Fully covered item has no verified proof: {key}")
        result.append({"id": key, "status": status, "proofs": links,
                       "tr": title, "en": translation[key][0], "source": citation,
                       "sourceEn": sources_en(citation)})
    if set(translation) != {row["id"] for row in result}:
        raise ValueError("Inventory translations do not match the source inventory.")
    return result


def weekly_topics(rows):
    weeks = {week: {"file": file, "tr": tr, "en": en, "topics": []}
             for week, (file, tr, en) in WEEKS.items()}
    ids = {row["id"] for row in rows}
    for key, (references, title_tr, title_en, note_tr, note_en) in read_table("weekly_topics.tsv").items():
        week, _, _ = key.partition(".")
        links = references.split()
        if not set(links) <= ids or not all((title_tr, title_en, note_tr, note_en)):
            raise ValueError(f"Invalid weekly topic: {key}")
        weeks[week]["topics"].append({"id": key, "refs": links, "title": {"tr": title_tr, "en": title_en},
                                     "note": {"tr": note_tr, "en": note_en}})
    if any(not week["topics"] for week in weeks.values()):
        raise ValueError("Every worksheet needs a study guide.")
    return weeks


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("--skip-trace", action="store_true", help="Build without the optional Lean goal traces")
    options = args.parse_args()
    proofs = sorted((ROOT / "CryptoLean").glob("Lecture*/*/Proof.lean"))
    if not proofs:
        raise SystemExit("No formalized proofs were found.")
    traces = gather_traces(proofs, options.skip_trace)
    lessons = read_table("proof_lessons.tsv")
    if set(lessons) != {path.parent.name for path in proofs}:
        raise ValueError("Every proof module needs a bilingual walkthrough.")
    result = []
    for proof in proofs:
        slug = proof.parent.relative_to(ROOT / "CryptoLean").as_posix()
        rel = proof.relative_to(ROOT).as_posix()
        entry = {"id": slug, "name": proof.parent.name, "group": slug.split("/")[0][-2:],
                 "source": {}, "locale": {}, "tex": {}}
        for i, language in enumerate(LANGUAGES):
            report = proof.with_name(f"Report_{language}.tex")
            key, content, axioms = read_report(report)
            lesson = lessons[entry["name"]][i].split(" || ")
            if len(lesson) < 3 or not all(lesson):
                raise ValueError(f"Expected an introduction and multiple proof steps for {slug} ({language})")
            content["lesson"] = lesson
            entry["key"] = key
            entry["locale"][language] = content
            entry["tex"][language] = report.read_text()
            entry["source"][language] = proof.with_name(f"Proof_{language}.lean").read_text()
            for path in (report, report.with_suffix(".pdf"), proof.with_name(f"Proof_{language}.lean")):
                dest = OUTPUT / "library" / slug / path.name
                dest.parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(path, dest)
        entry["axioms"] = axioms
        entry["aliases"] = {"tr": entry["name"], "en": folder_alias(entry["locale"]["en"]["title"])}
        source = proof.read_text()
        entry["canonical"] = source
        entry["theorems"] = trace_steps(source, traces.get(rel, []))
        entry["imports"] = re.findall(r"^import (.+)$", source, re.M)
        result.append(entry)
    result.sort(key=lambda p: (p["group"], p["key"], p["name"]))
    aliases = [(p["group"], p["aliases"]["en"]) for p in result]
    if len(aliases) != len(set(aliases)) or any(not alias for _, alias in aliases):
        raise ValueError("Expected unique English proof folders in each lecture.")
    rows = inventory(result)
    html = (SITE / "index.html").read_text()
    math_style = '<link rel="stylesheet" href="katex/katex.min.css">' if KATEX else ""
    math_scripts = ('<script defer src="katex/katex.min.js"></script>\n'
                    '  <script defer src="katex/auto-render.min.js"></script>') if KATEX else ""
    html = html.replace("<!-- MATH_STYLE -->", math_style).replace("<!-- MATH_SCRIPTS -->", math_scripts)
    assets = ("style.css", "app.js", "learning.js", "terminal.js", "topics.js")
    for asset in assets:
        shutil.copyfile(SITE / asset, OUTPUT / asset)
    for pdf in MASTERS.values():
        shutil.copyfile(ROOT / "docs" / pdf, OUTPUT / pdf)
    if KATEX:
        dest = OUTPUT / "katex"
        dest.mkdir(exist_ok=True)
        for asset in ("katex.min.js", "katex.min.css", "contrib/auto-render.min.js"):
            shutil.copyfile(KATEX / "dist" / asset, dest / Path(asset).name)
        shutil.copytree(KATEX / "dist" / "fonts", dest / "fonts", dirs_exist_ok=True)
        shutil.copyfile(KATEX / "LICENSE", dest / "LICENSE")
    data = {"proofs": result, "inventory": rows, "weeks": weekly_topics(rows), "groups": GROUPS, "masters": MASTERS,
            "math": bool(KATEX)}
    write_if_changed(OUTPUT / "catalog.js", "globalThis.CRYPTO_LEAN = " + json.dumps(data, ensure_ascii=False) + ";\n")
    for asset in (*assets, "catalog.js"):
        version = hashlib.sha256((OUTPUT / asset).read_bytes()).hexdigest()[:12]
        html = html.replace(f'"{asset}"', f'"{asset}?v={version}"')
    write_if_changed(OUTPUT / "index.html", html)
    print(f"{len(result)} proofs, {len(rows)} inventory records, {sum(bool(p['theorems'] and any(t['steps'] for t in p['theorems'])) for p in result)} with Lean traces. {OUTPUT / 'index.html'}")


if __name__ == "__main__":
    main()
