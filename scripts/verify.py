#!/usr/bin/env python3
"""Build Lean, audit theorem dependencies, and build standalone and collected Turkish PDFs."""

from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build"
DOCS = ROOT / "docs"
TOOLCHAIN = ROOT / ".tools" / "lean-4.19.0" / "bin"
STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
DECLARATION = re.compile(r"^(?:@\[[^\n]+\] )?(?:private )?(?:theorem|lemma) (\w+)", re.M)
AXIOMS = re.compile(
    r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)"
)
SECTION = re.compile(r"\\ProofSection\{([^}]+)\}\{([^}]+)\}")
TICK = chr(96)
AUDIT_MARKER = "% BEGIN GENERATED VERIFICATION"


def code(value):
    return f"{TICK}{value}{TICK}"


def run(command, environment, cwd=ROOT):
    done = subprocess.run(
        command, cwd=cwd, env=environment, text=True, stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT, errors="replace", check=False,
    )
    if done.returncode:
        raise SystemExit(f"{cwd}: {' '.join(command)}\n{done.stdout}")
    return done.stdout


def verify_module(path, environment):
    source = path.read_text()
    declarations = set(DECLARATION.findall(source))
    forbidden = re.search(r"\b(?:sorry|admit|sorryAx|axiom)\b", source)
    if forbidden:
        raise SystemExit(f"{path.relative_to(ROOT)}: yasak bildirim {forbidden.group()}")
    output = run(["lake", "env", "lean", "-DwarningAsError=true", str(path)], environment)
    results = {}
    for name, values in AXIOMS.findall(output):
        axioms = tuple(value.strip() for value in values.split(",") if value.strip())
        if set(axioms) - STANDARD_AXIOMS:
            raise SystemExit(f"{name}: beklenmeyen aksiyomlar {axioms}")
        results[name.rsplit(".", 1)[-1]] = axioms
    if results.keys() != declarations:
        raise SystemExit(f"{path.relative_to(ROOT)}: aksiyom denetimi ve bildirimler eşleşmedi")
    return results


def audit_report(results):
    lines = [
        r"\paragraph{Doğrulama ve aksiyomlar.} Lean 4.19.0 (6caaee842e94), Lake 5.0.0, WSL2.",
        r"Modül \texttt{lake build} ve bağımsız modül denetiminden geçti.",
        r"\begin{itemize}",
    ]
    for theorem, axioms in results.items():
        dependencies = ", ".join(r"\lean{" + a + "}" for a in axioms) if axioms else "aksiyom yok"
        lines.append(r"\item \lean{" + theorem + "} — " + dependencies)
    lines.append(r"\end{itemize}")
    return lines


def build_report_pdf(report, environment):
    out_dir = BUILD / "reports" / report.parent.relative_to(ROOT / "CryptoLean")
    out_dir.mkdir(parents=True, exist_ok=True)
    run(["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error",
         f"-outdir={out_dir}", report.name], environment, cwd=report.parent)
    pdf = out_dir / "Report.pdf"
    return report.with_suffix(".pdf"), pdf


def main():
    environment = os.environ.copy()
    if TOOLCHAIN.is_dir():
        environment["PATH"] = str(TOOLCHAIN) + os.pathsep + environment["PATH"]
    if not shutil.which("lake", path=environment["PATH"]):
        raise SystemExit("Lean 4.19.0 ve Lake bulunamadı.")
    environment.setdefault("SOURCE_DATE_EPOCH", "0")
    BUILD.mkdir(exist_ok=True)

    lean_version = run(["lean", "--version"], environment).strip()
    if "version 4.19.0," not in lean_version:
        raise SystemExit(f"Sabitlenmiş Lean 4.19.0 gerekli. Bulunan {lean_version}")
    lake_version = run(["lake", "--version"], environment).strip()
    latex_version = run(["pdflatex", "--version"], environment).splitlines()[0]
    run(["lake", "build"], environment)

    proof_paths = list((ROOT / "CryptoLean").glob("Lecture*/*/Proof.lean"))
    report_paths = set((ROOT / "CryptoLean").glob("Lecture*/*/Report.tex"))
    if report_paths != {p.with_name("Report.tex") for p in proof_paths}:
        raise SystemExit("Proof.lean ve Report.tex dosyaları eşleşmiyor.")

    labels = {}
    for proof in proof_paths:
        report = proof.with_name("Report.tex")
        match = SECTION.search(report.read_text())
        if not match:
            raise SystemExit(f"{report.relative_to(ROOT)} içinde rapor başlığı bulunamadı.")
        labels[proof] = match.groups()
    proof_paths.sort(key=lambda proof: (labels[proof][0], proof))
    report_updates = {}

    root_module = (ROOT / "CryptoLean.lean").read_text()
    lines = ["# Lean doğrulama kaydı", "", f"- {code(lean_version)}", f"- {code(lake_version)}",
             f"- {code(latex_version)}", f"- {code('lake build')} başarılı.",
             f"- Her modül {code('lake env lean -DwarningAsError=true')} ile ayrıca doğrulandı.", ""]
    index = ["# Doğrulanmış ispatlar", "",
             "Formel kapsam için her satırdaki rapora bakın. Dersin kalan kapsamı",
             "[envanterde](Envanter.md) ve [ilerleme kaydında](../PROGRESS.md) izlenir.", "",
             "| Envanter | Konu | Lean | Türkçe rapor | PDF |", "| --- | --- | --- | --- | --- |"]
    includes = []

    common_paths = sorted((ROOT / "CryptoLean" / "Common").glob("*.lean"))
    for path in common_paths + proof_paths:
        rel = path.relative_to(ROOT)
        results = verify_module(path, environment)
        lines += [f"## {rel.as_posix()}", ""]
        for theorem, axioms in results.items():
            dep = ", ".join(code(a) for a in axioms) if axioms else "aksiyom yok"
            lines.append(f"- {code(theorem)} — {dep}")
        lines.append("")
        if path in common_paths:
            continue
        module = ".".join(rel.with_suffix("").parts)
        if f"import {module}\n" not in root_module:
            raise SystemExit(f"{module} ana kütüphane modülünde eksik.")
        report = path.with_name("Report.tex")
        report_rel = report.relative_to(ROOT)
        key, title = labels[path]
        index.append(
            f"| {key} | {title.replace('--', '–')} | [Proof.lean](../{rel}) | "
            f"[Report.tex](../{report_rel}) | [PDF](../{report_rel.with_suffix('.pdf')}) |"
        )
        includes.append(r"\input{" + report_rel.as_posix() + "}")
        body = report.read_text().partition(AUDIT_MARKER)[0].rstrip()
        audit = "\n".join(audit_report(results))
        report_updates[report] = f"{body}\n\n{AUDIT_MARKER}\n{audit}\n\n\\FinishProofReport\n"

    for report, contents in report_updates.items():
        if report.read_text() != contents:
            report.write_text(contents)

    included = BUILD / "RaporGirdileri.tex"
    inclusion_contents = "\n".join(includes) + "\n"
    if not included.exists() or included.read_text() != inclusion_contents:
        included.write_text(inclusion_contents)
    latex = run(["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error",
                 "-outdir=build", "docs/TopluRapor.tex"], environment)
    (BUILD / "latexmk.log").write_text(latex)
    with ThreadPoolExecutor(max_workers=4) as executor:
        reports = list(executor.map(lambda report: build_report_pdf(report, environment), report_updates))
    for destination, pdf in reports:
        if not destination.exists() or destination.read_bytes() != pdf.read_bytes():
            shutil.copyfile(pdf, destination)
    shutil.copyfile(BUILD / "TopluRapor.pdf", DOCS / "TopluRapor.pdf")
    (DOCS / "Dogrulama.md").write_text("\n".join(lines))
    (DOCS / "Indeks.md").write_text("\n".join(index) + "\n")
    print(f"{len(proof_paths)} doğrulanmış ispat modülü, {len(reports)} ayrı PDF ve toplu rapor hazır.")


if __name__ == "__main__":
    main()
