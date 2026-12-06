"""Bilingual names, source labels and generated report editions."""

from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
CONTENT = ROOT / "site" / "content"
LANGUAGES = ("tr", "en")
SECTION = re.compile(r"\\ProofSection\{([^}]+)\}\{([^}]+)\}")
SOURCE = re.compile(r"^\\Source\{(.+)\}$", re.M)
AUDIT_MARKER = "% BEGIN GENERATED VERIFICATION"
DOC_COMMENT = re.compile(r"/--[\s\S]*?-/")
REPORT_HEADER = r"""\ifdefined\CryptoLeanCombined
\else
  \documentclass[11pt,a4paper]{article}
  \newcommand{\CryptoLeanEnglish}{}
  \InputIfFileExists{docs/RaporBicimi.tex}{}{\input{../../../docs/RaporBicimi.tex}}
  \newcommand{\FinishProofReport}{\end{document}}
  \begin{document}
  \RaggedRight\sloppy
\fi
"""

SOURCE_TERMS = {
    "Chernoff için başvurulan sonuç": "Chernoff is cited",
    "nicel sonuç ayrıca belirtilmemiş": "no separate quantitative result is stated",
    "alıştırmaları": "exercises",
    "ileri yönün ispatı alıştırma": "forward implication left as an exercise",
    "ilgili alıştırma": "related exercise",
    "asal mod döngüselliği kitapta başvurulan sonuç": "cyclicity modulo a prime is cited",
    "asal dağılımı kaynak sonucu": "prime distribution is cited",
    "atıf": "reference",
    "sonraki inşaların bir kısmını atlıyor": "omits some later constructions",
    "slayttaki genel PKCS güvenlik iddiası": "general PKCS security claim in the slides",
    "OAEP için tam koşullar alt bölüme bağlı": "see the subsection for the full OAEP assumptions",
    "kısmi Ö": "partial sketch",
    "birleşik üç iddia için tam ispat saptanmadı": "no complete proof for all three claims was found",
    "12.20 standart modelde": "12.20 is in the standard model",
    "12.22 ispatı 12.38'e atıf niteliğinde": "the proof of 12.22 refers to 12.38",
    "literatüre işaret": "points to the literature",
    "model ve deney uyumu gerekir": "the model and experiment must match",
    "yerel kitap yok": "book unavailable locally",
    "detaylı kanıt kapsamı doğrulanmadı": "detailed proof coverage remains unverified",
    "bu kitapta yok": "not in the book",
    "diğerleri bileşim": "the other results follow by composition",
    "12.35 ROM gerektirmeyen §12.5.3 sonucudur": "12.35 is a §12.5.3 result in the standard model",
    "ek okuma": "additional reading",
    "Föyde MC §5.1–5.5 öneriliyor, ancak kitap ve ayrı Lecture 14 slaytı yerel arşivde bulunamadı.":
        "The worksheet recommends MC §5.1–5.5. The book and the separate Lecture 14 slides are unavailable in the local archive.",
    "Bu konuya ait ayrı slayt bulunamadı.": "No separate slide deck for this topic was located.",
    "Yerel Lecture 13 slayt dosyası ROM konusundadır.": "The local Lecture 13 slide deck covers the random-oracle model.",
    "İlgili soru için Lecture 09 slayt sayfası saptanmadı.": "No Lecture 09 slide was identified for this question.",
    "slayt dosyası mevcut koleksiyonda bulunamadı": "slides are unavailable in the collection",
    "slaytı bulunamadı": "slides are unavailable",
    "Ayrı Lecture": "Separate Lecture",
    "arka plan okuması": "background reading",
    "karşılaştırma bağlamı": "for comparison",
    "problemleri": "problems",
    "çevresi": "and surrounding discussion",
    "bağlamı": "for context",
    "inşası": "construction",
    "s. ": "p. ",
    "slayt ": "slide ",
    "Teorem ": "Theorem ",
    "Önermeler ": "Propositions ",
    "Önerme ": "Proposition ",
    "İddia ": "Claim ",
    "Sonuç ": "Corollary ",
    "İnşa ": "Construction ",
    "Bölüm ": "Chapter ",
    "Ek ": "Appendix ",
    "alıştırmalar ": "exercises ",
    "alıştırma ": "exercise ",
    " soru ": " question ",
    " ve ": " and ",
}


def read_table(name):
    rows = {}
    for line in (CONTENT / name).read_text().splitlines():
        if line and not line.startswith("#"):
            key, *values = line.split("\t")
            if key in rows:
                raise ValueError(f"{name}: duplicate key {key}")
            rows[key] = values
    return rows


def sources_en(text):
    for original, english in SOURCE_TERMS.items():
        text = text.replace(original, english)
    return text


def english_report(turkish, content):
    key = SECTION.search(turkish)[1]
    source = sources_en(SOURCE.search(turkish)[1])
    title, statement, proof, lean = content
    paragraphs = "\n".join(
        rf"\paragraph{{{heading}.}} {text}"
        for heading, text in (
            ("Statement and assumptions", statement),
            ("Intuition and proof", proof),
            ("Lean", lean),
        )
    )
    return f"{REPORT_HEADER}\n\\ProofSection{{{key}}}{{{title}}}\n\\Source{{{source}}}\n{paragraphs}"


def write_if_changed(path, content):
    if not path.exists() or path.read_text() != content:
        path.write_text(content)


def localize_lean(proof, translations):
    source = proof.read_text()
    comments = DOC_COMMENT.findall(source)
    if len(comments) != len(translations):
        raise ValueError(f"{proof}: expected {len(comments)} translated doc comments")
    localized = iter(translations)
    turkish = DOC_COMMENT.sub(lambda _: f"/-- {next(localized)} -/", source)
    if DOC_COMMENT.sub("", source) != DOC_COMMENT.sub("", turkish):
        raise ValueError(f"{proof}: a translation changes the Lean source outside doc comments")
    for language, edition in (("tr", turkish), ("en", source)):
        write_if_changed(proof.with_name(f"Proof_{language}.lean"), edition)
