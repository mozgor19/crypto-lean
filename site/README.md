# CryptoLean

COMP 443 için çevrimdışı çalışabilen TR/EN ispat kütüphanesi. Normal arama
teorem adlarını, konuları ve envanter kimliklerini tarar. Gelişmiş aramada
kütüphane terminali açılır. Örneğin sırasıyla `ls`, `cd Lecture02`,
`ls`, `cd Shannon` ve `cat Proof_en.lean` çalıştırılabilir. Ayrıca `open`,
`find`, `pwd`, `inventory`, `lang`, `clear` ve `help` desteklenir.

## WSL’de çalıştırma

Repo kökünden `python3 scripts/serve_site.py` çalıştır. Varsayılan adres
`http://127.0.0.1:8765/`. Yerel hazırlık tamamlandığında `build/site/index.html`
dosyası da doğrudan açılabilir. Sunucu yalnızca üretilen site dosyalarını
sunucu kökü yapar. Terminal komutları kütüphane içinde çalışır.

```sh
npm ci --prefix site
python3 scripts/verify.py
python3 scripts/build_site.py
```

İlk komut formülleri çevrimdışı render etmek için sabitlenmiş KaTeX paketini
kurar. Daha önce `.tools/site-deps` içinde kurulduysa o sürüm de kullanılabilir.
KaTeX bulunmazsa formüller LaTeX metni olarak görünür. Derlenmiş site çalışma
anında ağ bağımlılığı taşımaz.

Her ispat klasörünün `Proof.lean` dosyası Lake'in kullandığı esas modüldür.
`Proof_tr.lean` ve `Proof_en.lean` aynı Lean kodunun dil sürümleridir.
`Report_tr.tex` ve `Report_en.tex` kendi klasöründen pdfLaTeX ile derlenebilir.
Doğrulama işlemi iki dilin PDF’lerini, ispat indeksini ve toplu raporları üretir.

Adım görünümü, sitedeki kodun tarayıcıda yürütülmesi yerine, `ProofTrace.lean`
aracının Lean’deki gerçek elaboration çıktılarından aldığı hedefleri oynatır.
Taktik kullanmayan terim ispatları için bildirim ve kaynak kodu gösterilir.
İngilizce editoryal metinler `content/proofs_en.tsv` ve
`content/inventory_en.tsv` dosyalarındadır. `content/coverage.tsv` envanterde
tam karşılandığı kabul edilen kayıtları içerir. Bir kaydın doğrulanmış bir
alt ispatı bulunması onu tek başına tam kapsamlı yapmaz.
