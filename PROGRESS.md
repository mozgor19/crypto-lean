# COMP 443 formalizasyon ilerlemesi

## Kaynaklar ve çalışma ortamı

- İlk kaynak taraması ve doğrulanabilen adayların sıralı dökümü [Envanter](docs/Envanter.md) içinde. Satırlarda matematiksel iddia, kaynak yeri ve kaynakta bulunan ispatın niteliği var.
- [Kaynak kaydı](docs/Kaynaklar.md) sürüm ve dönemsel akademik dürüstlük bulgularını içeriyor. Yerel arşivde yedi slayt seti, Week1–14 föyleri, örnek sınav ve çözüm dosyaları, KL üçüncü baskı 2025 EPUB var. Yerel dosyaların [SHA-256 dökümü](docs/Kaynak-SHA256.txt) kayıtlı.
- Lecture 05, 07, 08, 10, 11, 12 ve 14 numaralı slaytlar yerel arşivde yok. İlgili Week ve kitap içerikleri üzerinden çalışılabiliyor. Bu slaytların özgün kapsamı, sitenin genel erişime açık bölümünde bulunamadı. Week14'ün “MC book” kaynağı da yerel arşivde bulunamadı.
- Genel Koç öğrenci AI politikası ve Lecture 01 kopya kuralı bulundu. Döneme özel tam izlence ve varsa COMP 443 AI maddesi doğrulanamadı. Üretilen metin ve kod bağımsız çalışma materyali olarak kaydediliyor.
- WSL2 içinde Lean 4.19.0 ve Lake 5.0.0 kuruldu. Resmî Linux sürümü proje içindeki yok sayılan `.tools/lean-4.19.0-linux` dizininde. Arşiv SHA-256 değeri `6fe3ce97a58f44e2b3567d455b994eacec5bfe9ae7774f2a573444480ba813fe`. İlk /tmp kurulumu geçici ortam temizliğinde kaybolduğu için kalıcı proje dizinine alındı.
- TeX Live 2023/Debian'daki LuaLaTeX font yükleyicisi eksik. Yerel pdfLaTeX ve Latin Modern ile Türkçe PDF üretimi kullanılıyor.
- `sources/`, `.lake/`, `.tools/` ve `build/` Git dışında. Git yalnız bu çalışma ağacında kullanıldı. Uzak depoya gönderim yapılmadı.

## Formalizasyon ve doğrulama

[İndeks](docs/Indeks.md) ve [aksiyom kayıtları](docs/Dogrulama.md), `python3 scripts/verify.py` başarılı olduğunda üretilir. Her satır karşılık gelen `Proof.lean` ile Türkçe `Report.tex` dosyasına bağlanır. Raporlar, ispatlanan kapsamı ve ilgili envanter satırının açık kalan kısımlarını belirtir. Toplu PDF [TopluRapor.pdf](docs/TopluRapor.pdf).

Doğrulama, kütüphanenin `lake build` ile derlenmesini, her modülün ayrıca Lean ile kontrolünü ve her teoremin aksiyomlarının gözden geçirilmesini kapsar. Ortak aksiyomlar Lean'in `propext`, `Classical.choice` ve `Quot.sound` temelleriyle sınırlı tutulur. Her kriptografik zorluk iddiası ilgili güvenlik modelinin bir varsayımıdır.

## Açık işler

- Envanterde tarama tamamlanabilen kaynakların kapsamı var. Eksik slaytlar, Week14'ün MC kitabı ve erişim gerektiren dönemsel izlence kaynak kapsamını sınırlıyor.
- Lecture 01–02 için kaynaklar, klasik doğruluk, sonlu olasılık, kusursuz gizlilik eşdeğerlikleri, OTP ve Shannon'ın deterministik karakterizasyonu üzerinde çalışıldı. Doğum günü analitik sınırları, Ek A'nın diğer eşitsizlikleri ve envanterdeki ek örneklerin tüm formalizasyonu bekliyor.
- Lecture 03–06 için sonlu deney, güvenlik ispatı adımı ve cebir lemmaları mevcut. Durumlu oracle, rastgele PPT ve güvenlik parametreli oyunun maliyet modeli ile henüz formalize edilmemiş PRG, PRF, CPA, CCA ve OWF/PRP indirgemeleri açık.
- Sayı teorisi, Lecture 09 açık anahtar ve Lecture 13 ROM sonuçlarında doğrulanan cebir ve transkript adımları indekste. Envanterin geri kalan sayı teorisi sonuçları ve tam açık anahtar/ROM indirgemeleri açık.
- Week13–14 ileri konularında envanterdeki tüm sonuçların Lean ile ispatı açık. Bilineer eşlemelerin özgün okuma kapsamı kaynak eksikliği nedeniyle doğrulanamadı.
