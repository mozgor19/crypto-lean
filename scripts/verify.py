#!/usr/bin/env python3
"""Build Lean, audit theorem dependencies, and build standalone and collected Turkish PDFs."""

from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import re
import shutil
import subprocess

from localization import (
    AUDIT_MARKER, LANGUAGES, SECTION, english_report, localize_lean, read_table, write_if_changed,
)

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build"
DOCS = ROOT / "docs"
TOOLCHAIN = ROOT / ".tools" / "lean-4.19.0" / "bin"
STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
DECLARATION = re.compile(r"^(?:@\[[^\n]+\] )?(?:private )?(?:theorem|lemma) (\w+)", re.M)
AXIOMS = re.compile(
    r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)"
)
TICK = chr(96)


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


def audit_report(results, language):
    lines = [
        r"\paragraph{Doğrulama ve aksiyomlar.} Lean 4.19.0 (6caaee842e94), Lake 5.0.0, WSL2.",
        r"Modül \texttt{lake build} ve bağımsız modül denetiminden geçti.",
        r"\begin{itemize}",
    ]
    if language == "en":
        lines[:2] = [
            r"\paragraph{Verification and axioms.} Lean 4.19.0 (6caaee842e94), Lake 5.0.0, WSL2.",
            r"The module passed \texttt{lake build} and standalone elaboration.",
        ]
    for theorem, axioms in results.items():
        dependencies = ", ".join(r"\lean{" + a + "}" for a in axioms) if axioms else ("no axioms" if language == "en" else "aksiyom yok")
        lines.append(r"\item \lean{" + theorem + "} — " + dependencies)
    lines.append(r"\end{itemize}")
    return lines


def build_report_pdf(report, environment):
    out_dir = BUILD / "reports" / report.parent.relative_to(ROOT / "CryptoLean")
    out_dir.mkdir(parents=True, exist_ok=True)
    run(["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error",
         f"-outdir={out_dir}", report.name], environment, cwd=report.parent)
    pdf = out_dir / report.with_suffix(".pdf").name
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
    report_paths = set((ROOT / "CryptoLean").glob("Lecture*/*/Report_tr.tex"))
    if report_paths != {p.with_name("Report_tr.tex") for p in proof_paths}:
        raise SystemExit("Proof.lean ve Report_tr.tex dosyaları eşleşmiyor.")

    labels = {}
    for proof in proof_paths:
        report = proof.with_name("Report_tr.tex")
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
             "| Envanter | Konu | Lean | LaTeX | PDF |", "| --- | --- | --- | --- | --- |"]
    includes = {language: [] for language in LANGUAGES}
    english = read_table("proofs_en.tsv")
    comments = read_table("lean_comments_tr.tsv")
    if set(english) != {path.parent.name for path in proof_paths}:
        raise SystemExit("The English reports and proof modules do not match.")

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
        report = path.with_name("Report_tr.tex")
        report_rel = report.relative_to(ROOT)
        key, title = labels[path]
        localize_lean(path, comments.get(path.parent.name, []))
        turkish = report.read_text().partition(AUDIT_MARKER)[0].rstrip()
        editions = {"tr": turkish, "en": english_report(turkish, english[path.parent.name])}
        index.append(
            f"| {key} | {title.replace('--', '–')} | "
            f"[TR](../{rel.with_name('Proof_tr.lean')}) / [EN](../{rel.with_name('Proof_en.lean')}) | "
            f"[TR](../{report_rel}) / [EN](../{report_rel.with_name('Report_en.tex')}) | "
            f"[TR](../{report_rel.with_suffix('.pdf')}) / [EN](../{report_rel.with_name('Report_en.pdf')}) |"
        )
        for language, body in editions.items():
            local_report = report.with_name(f"Report_{language}.tex")
            includes[language].append(r"\input{" + local_report.relative_to(ROOT).as_posix() + "}")
            audit = "\n".join(audit_report(results, language))
            report_updates[local_report] = f"{body}\n\n{AUDIT_MARKER}\n{audit}\n\n\\FinishProofReport\n"

    for report, contents in report_updates.items():
        write_if_changed(report, contents)

    for language, master, inputs in (
        ("tr", "TopluRapor", "RaporGirdileri"),
        ("en", "CollectedReport_en", "RaporGirdileri_en"),
    ):
        write_if_changed(BUILD / f"{inputs}.tex", "\n".join(includes[language]) + "\n")
        latex = run(["latexmk", "-pdf", "-interaction=nonstopmode", "-halt-on-error",
                     "-outdir=build", f"docs/{master}.tex"], environment)
        (BUILD / f"latexmk_{language}.log").write_text(latex)
        shutil.copyfile(BUILD / f"{master}.pdf", DOCS / f"{master}.pdf")
    with ThreadPoolExecutor(max_workers=4) as executor:
        reports = list(executor.map(lambda report: build_report_pdf(report, environment), report_updates))
    for destination, pdf in reports:
        if not destination.exists() or destination.read_bytes() != pdf.read_bytes():
            shutil.copyfile(pdf, destination)
    (DOCS / "Dogrulama.md").write_text("\n".join(lines))
    (DOCS / "Indeks.md").write_text("\n".join(index) + "\n")
    print(f"{len(proof_paths)} doğrulanmış ispat modülü, {len(reports)} ayrı PDF ve TR/EN toplu raporları hazır.")


if __name__ == "__main__":
    main()
