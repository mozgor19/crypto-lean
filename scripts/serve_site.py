#!/usr/bin/env python3
"""Build and serve the proof library on the WSL loopback interface."""

import argparse
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
import subprocess
import sys

from build_site import OUTPUT, ROOT


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--port", type=int, default=8765)
    cli.add_argument("--no-rebuild", action="store_true")
    args = cli.parse_args()
    if not args.no_rebuild:
        subprocess.run([sys.executable, "scripts/build_site.py"], cwd=ROOT, check=True)
    if not (OUTPUT / "index.html").is_file():
        cli.error("Build the local site before starting with --no-rebuild.")
    handler = partial(SimpleHTTPRequestHandler, directory=str(OUTPUT))
    with ThreadingHTTPServer(("127.0.0.1", args.port), handler) as server:
        print(f"http://127.0.0.1:{server.server_port}/", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
