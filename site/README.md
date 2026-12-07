# CryptoLean

## Türkçe

WSL’de repo kökünden çalıştır.

~~~sh
python3 scripts/serve_site.py
~~~

Adres [127.0.0.1:8765](http://127.0.0.1:8765/). Sunucu Lean 4.19.0 ile
ispat adımlarını yeniden çalıştırır ve istek üzerine PDF üretir. Derlenmiş
siteyi doğrudan `build/site/index.html` üzerinden de okuyabilirsin.
Bu açılış biçiminde derlemede kaydedilen hedefler ve mevcut PDF’ler kullanılabilir.

Masaüstünde terminal sağda açılır. **Sabitlemeyi kaldır** terminali sayfanın
akışına alır. **Kapat** gizler ve **Terminal** yeniden açar. Küçük ekranda
terminal sağ alta sabitlenir ve ispat alanı üstünde bağımsız kayar. Sayfa gezinirken terminalin
çalışma klasörü ve oturum geçmişi korunur. Tab komut ve yol tamamlar.
`lang tr` ve `lang en` sayfayı, yardımı ve görünen yolları birlikte değiştirir.
Her iki dilin yol takma adları geçerlidir.

~~~text
help
man pdf
cd /Ders01/Kaydirma
cat Proof.lean | grep -n theorem
lean . shift_correct
pdf Report.tex
pdf MatematikselIspat.txt
pdf LeanAdimlari.txt
pdf -- cat Proof.lean | grep -n theorem
pdf @page
~~~

`pdf Report.tex` ispatın derlenmiş LaTeX raporunu açar.
`pdf MatematikselIspat.txt`, `pdf LeanAdimlari.txt` ve
`pdf -- <komut>` yeni metin PDF’leri üretir. `pdf @page`, açık sayfaya
göre ispat raporu, klasör ağacı, envanter, Lean kılavuzu veya toplu PDF seçer.
Terminal komutları kütüphanenin dosya ağacını kullanır.

Her ispat sayfasında ifade, varsayımlar, sıralı matematiksel gerekçe ve Lean
açıklaması var. **Konular** bölümü Week 1–14 föylerindeki “Learn These Topics
Really Well” hedeflerini iki dilde açıklar ve ilgili Lean durumuyla envantere
bağlar. **Lean adımları** seçilen taktiğin açıklamasını ve hedeflerini doğrudan
gösterir. Kaynak kodu ve yerel varsayımlar açılabilir. **Adımı çalıştır**, seçilen taktiğin öncesi ve sonrasındaki
hedefleri görmek için modülü asıl bağlamıyla yeniden işler.
**Bildirimi denetle**, seçili bildirimin tipini ve aksiyomlarını gösterir.
Terim ispatları da bu yolla denetlenebilir. **Modülü denetle** Lean
dosyasının tüm çıktısını getirir.

## English

Run from the repository root in WSL.

~~~sh
python3 scripts/serve_site.py
~~~

Open [127.0.0.1:8765](http://127.0.0.1:8765/). The server reruns proof
steps with Lean 4.19.0 and generates PDFs on demand. You can also read the
built site by opening `build/site/index.html` directly and use its recorded
goals and existing PDFs.

On desktop the terminal opens on the right. **Unpin** places it in the page flow.
**Close** hides it and **Terminal** reopens it. On small displays the panel docks
at the bottom right and the proof area scrolls above it. Page navigation preserves the working directory and session
history. Use Tab to complete commands and paths. `lang tr` and `lang en`
change the page, help, and displayed paths together. Path aliases in either
language work in both interfaces.

~~~text
help
man pdf
cd /Lecture01/shift-and-caesar-cipher-correctness
cat Proof.lean | grep -n theorem
lean . shift_correct
pdf Report.tex
pdf MathematicalProof.txt
pdf LeanWalkthrough.txt
pdf -- cat Proof.lean | grep -n theorem
pdf @page
~~~

`pdf Report.tex` opens the compiled LaTeX report.
`pdf MathematicalProof.txt`, `pdf LeanWalkthrough.txt`, and
`pdf -- <command>` generate new text PDFs. `pdf @page` selects a
proof report, directory tree, inventory, Lean guide, or collected PDF based
on the current page. Terminal commands operate on the library file tree.

Every proof page includes the statement, assumptions, ordered mathematical
reasoning, and a Lean explanation. **Topics** covers the Week 1–14 worksheet
objectives under “Learn These Topics Really Well” and links to their related
Lean statuses. **Lean steps** shows the selected tactic’s explanation and
targets first. Source code and local assumptions can be expanded. **Run step** re-elaborates the module in
its original context and displays the selected tactic’s goals before and after.
**Check declaration** shows the selected declaration’s type and axioms,
including for term proofs. **Check module** shows the output for the whole file.

## Derleme / Build

~~~sh
npm ci --prefix site
python3 scripts/verify.py
python3 scripts/build_site.py
~~~

Formüller için yerel KaTeX 0.16.22, yeni PDF’ler için WSL Python ortamında
ReportLab 4.5.1 ve DejaVu yazı tipleri kullanıldı. ReportLab gerekiyorsa
WSL’de `python3 -m pip install --target .tools/site-pdf reportlab==4.5.1`
ile proje altına kurulabilir. Bu kurulumla sunucuyu
`PYTHONPATH=.tools/site-pdf python3 scripts/serve_site.py` şeklinde başlat.

Formula rendering uses local KaTeX 0.16.22. On-demand PDFs were tested with
ReportLab 4.5.1 and DejaVu fonts in WSL. If needed, run
`python3 -m pip install --target .tools/site-pdf reportlab==4.5.1` in WSL
and launch with `PYTHONPATH=.tools/site-pdf python3 scripts/serve_site.py`.

İngilizce rapor metinleri / English report text are in `content/proofs_en.tsv`.
Envanter çevirileri / Inventory translations are in `content/inventory_en.tsv`.
Tam kapsamlı envanter satırları / Fully covered inventory entries are in
`content/coverage.tsv`.
