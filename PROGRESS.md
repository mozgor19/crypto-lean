# COMP 443 formalizasyon ilerlemesi

Son doğrulamada 60 Lean modülü, 120 bağımsız TR/EN ispat PDF’si ve iki toplu rapor derlendi. 90 envanter satırı ispatları, alt sonuçları, varsayımları ve eksik kaynakları içerir. Toplu rapor doğrulanabilen çalışma kapsamını belgeliyor.

## Kaynaklar ve çalışma ortamı

- İlk kaynak taraması ve doğrulanabilen adayların sıralı dökümü [Envanter](docs/Envanter.md) içinde. Satırlarda matematiksel iddia, kaynak yeri ve kaynakta bulunan ispatın niteliği var.
- [Kaynak kaydı](docs/Kaynaklar.md) sürüm ve dönemsel akademik dürüstlük bulgularını içeriyor. Yerel arşivde yedi slayt seti, Week1–14 föyleri, örnek sınav ve çözüm dosyaları, KL üçüncü baskı 2025 EPUB var. Yerel dosyaların [SHA-256 dökümü](docs/Kaynak-SHA256.txt) kayıtlı.
- Lecture 05, 07, 08, 10, 11, 12 ve 14 numaralı slaytlar yerel arşivde yok. İlgili Week ve kitap içerikleri üzerinden çalışılabiliyor. Bu slaytların özgün kapsamı, sitenin genel erişime açık bölümünde bulunamadı. Week14'ün “MC book” kaynağı da yerel arşivde bulunamadı.
- Genel Koç öğrenci AI politikası ve Lecture 01 kopya kuralı bulundu. Döneme özel tam izlence ve varsa COMP 443 AI maddesi doğrulanamadı. Üretilen metin ve kod bağımsız çalışma materyali olarak kaydediliyor.
- WSL2 içinde Lean 4.19.0 ve Lake 5.0.0 kuruldu. Resmî Linux sürümü proje içindeki yok sayılan `.tools/lean-4.19.0-linux` dizininde. Arşiv SHA-256 değeri `6fe3ce97a58f44e2b3567d455b994eacec5bfe9ae7774f2a573444480ba813fe`. İlk /tmp kurulumu geçici ortam temizliğinde kaybolduğu için kalıcı proje dizinine alındı.
- TeX Live 2023/Debian'daki LuaLaTeX font yükleyicisi eksik. Yerel pdfLaTeX ve Latin Modern ile Türkçe PDF üretimi kullanılıyor.
- `sources/`, `.lake/`, `.tools/` ve `build/` çalışma dalında Git dışında. Git yalnız bu çalışma ağacında kullanıldı. Yayın dalında WSL’de üretilen site dosyaları bulunur.

## Formalizasyon ve doğrulama

[İndeks](docs/Indeks.md) ve [aksiyom kayıtları](docs/Dogrulama.md), `python3 scripts/verify.py` başarılı olduğunda üretilir. Her satır ispat klasöründeki `Proof_tr.lean`, `Proof_en.lean` ve iki dildeki LaTeX/PDF raporlarını gösterir. Her LaTeX raporu kendi klasöründen pdfLaTeX ile derlenebilir. Toplu raporlar [Türkçe](docs/TopluRapor.pdf) ve [İngilizce](docs/CollectedReport_en.pdf) olarak mevcut.

Doğrulama, kütüphanenin `lake build` ile derlenmesini, her modülün ayrıca Lean ile kontrolünü ve her teoremin aksiyomlarının gözden geçirilmesini kapsar. Ortak aksiyomlar Lean'in `propext`, `Classical.choice` ve `Quot.sound` temelleriyle sınırlı tutulur. Her kriptografik zorluk iddiası ilgili güvenlik modelinin bir varsayımıdır.

## Açık işler

- Envanterde tarama tamamlanabilen kaynakların kapsamı var. Eksik slaytlar, Week14'ün MC kitabı ve erişim gerektiren dönemsel izlence kaynak kapsamını sınırlıyor.
- Lecture 01–02 için kaynaklar, klasik doğruluk, sonlu olasılık, kusursuz gizlilik eşdeğerlikleri, OTP ve Shannon'ın deterministik karakterizasyonu üzerinde çalışıldı. Doğum günü alt sınırı, Ek A'nın diğer eşitsizlikleri ve envanterdeki ek örneklerin tüm formalizasyonu bekliyor.
- Lecture 03–06 için sonlu deney, güvenlik ispatı adımı ve cebir lemmaları mevcut. Durumlu oracle, rastgele PPT ve güvenlik parametreli oyunun maliyet modeli ile henüz formalize edilmemiş PRG, PRF, CPA, CCA ve OWF/PRP indirgemeleri açık.
- Sayı teorisi, Lecture 09 açık anahtar ve Lecture 13 ROM sonuçlarında doğrulanan cebir ve transkript adımları indekste. Envanterin geri kalan sayı teorisi sonuçları ve tam açık anahtar/ROM indirgemeleri açık.
- Week13–14 ileri konularında Paillier ve Goldwasser–Micali homomorfizma hesapları, Rabin'in EBOB adımı ve bilineer üs özdeşliği doğrulandı. Bu inşaların tam doğruluk, güvenlik ve somut grup iddialarının kalan kısmı açık. Bilineer eşlemelerin özgün okuma kapsamı kaynak eksikliği nedeniyle doğrulanamadı.

## Envanterle eşleme

İndeksteki eşleşme, ilgili envanter kaydında en az bir Lean sonucu olduğunu gösterir. Bir satır birden çok iddia içerdiğinde raporun ifade ve varsayımlar bölümü hangisinin kapsandığını belirtir.

| Alan | Doğrulanan ve açık kalan kapsam |
| --- | --- |
| Lecture 01 | L01.01–L01.08 içinde kaydırma, karakter şifreleri, Bayes, birleşim, doğum günü sayımı/üst sınırı ve sonlu beklenti sonuçları var. L01.06 alt sınır, L01.08 kalan yoğunlaşma sonuçları, L01.09 ve Week1'in ek hesaplamaları açık. |
| Lecture 02 | L02.01–L02.07 ve L02.09 için sonlu deney ispatları var. L02.08 ve L02.10 açık. |
| Lecture 03 | L03.01, L03.03–05, L03.07, L03.09–10 için doğrulanan teoremler var. L03.02, L03.06, L03.08, L03.11–12 ve kapsamı kısmi satırlardaki oracle/PPT adımları açık. |
| Lecture 04 | L04.01, L04.03, L04.05–06, L04.08–09 ve L04.11 için cebir/olay teoremleri var. L04.02, L04.04, L04.07, L04.10, L04.12 ve kapsamı kısmi satırlardaki güvenlik indirgemeleri açık. |
| Lecture 06 | L06.01, L06.05, L06.07, L06.09 için ispatlanan alt sonuçlar var. L06.02–04, L06.06, L06.08, L06.10 ile tam Goldreich–Levin, PRP ve çok örnekli güvenlik ispatları açık. |
| Lecture 07–08 | L07.01–L07.05, L08.02 ve L08.04 için alt sonuçlar var. Abel olmayan gruplar için genel mertebe teoremi, totient, döngüsel gruplar ve Miller–Rabin başta olmak üzere kalan sayı teorisi açık. |
| Lecture 09 | L09.01–02, L09.04–07, L09.09–11 için doğrulanan cebir/simülasyon sonuçları var. L09.03, L09.08, L09.12–13 ve kapsamı kısmi satırlardaki tam güvenlik sonuçları açık. |
| Lecture 13 | L13.01, L13.03, L13.05 için alt sonuçlar var. L13.02, L13.04, L13.06–07 ve tam tembel örnekleme/ROM indirgemeleri açık. |
| İleri konular | W13.01, W13.04–05 ve W14.02 için alt sonuçlar var. W13.02–03, W14.01 ve diğer satırların kalan kapsamı açık. |

## Yerel web kütüphanesi

TR/EN site 60 ispat sayfasını ve 90 envanter kaydını içerir. Lean 4.19.0 hedef çıktısı 56 modülde adım görünümünü besler. Terim ispatları için kaynak kodu bulunur. Site yerelde çalışır. Başlatma ve derleme bilgileri [site/README.md](site/README.md) içinde.

Sağ terminal, sayfa gezinirken oturumunu korur. TR/EN takma yollar, Tab
tamamlama, komut geçmişi, boru hatları ve anında PDF üretimi eklendi.
Sayfa başına matematiksel ispat adımları, on bir çift dilli çözümlü örnek ve
Lean kılavuzu eklendi. 130 bildirimin her biri canlı Lean ile
denetlenebilir. 56 modülde 931 taktik ve taktiklerin altında 281 tekil
yeniden yazma, yerel sunucu üzerinden özgün ispat bağlamında yeniden
çalıştırılabilir. Mevcut toplu raporlar ayrı sekmede açılır.

Site değişiklikleri WSL2’de Lean 4.19.0, Chromium/Playwright ve ReportLab
4.5.1 ile sınandı. 130 bildirimin tamamı ayrı ayrı `#check` ve
`#print axioms` ile yeniden denetlendi. AI katkısı terminal ve sunucu
uygulamasını, iki dilli örnek ve kılavuz metinlerini ve doğrulama
betiklerini kapsar.

Dar ekranda sabit terminalin ispat bağlantılarını örtmesi giderildi.
360, 390 ve 800 piksel genişlikte, terminal açıkken ilk ve sonraki ispat
bağlantıları Chromium ile sınandı.

Lean’in sözdizimi kayıtları adım listesinden ayıklandı. `rw` altındaki
kurallar ait oldukları satırda gösterilir. Yeniden yazma sonunda Lean
eşitliği refleksiviteyle kapatırsa bunun açıklaması aynı satırdadır.
Modüler RSA sayfasında dört bildirimin rolü, yeniden yazma kuralları ve
sayısal örnek iki dilde açıklandı.

## Haftalık çalışma konuları ve ispat incelemesi

Week 1–14 için yerel 13 föyün ilk PDF sayfasındaki “Learn These Topics
Really Well” sütunu sırayla denetlendi. Week 7 ve 8 aynı PDF’yi kullanır.
[49 iki dilli çalışma notu](site/content/weekly_topics.tsv) gerekli
kavramları, ispat fikirlerini ve ilgili envanter kimliklerini içerir.
Baskı ve bölüm eşlemeleri [kaynak kaydında](docs/Kaynaklar.md) bulunur.
Kavramsal notlar ve envanterdeki kısmi veya açık Lean kapsamı sitede
ayrı ayrı okunabilir. Envanterde 19 doğrulanmış, 38 kısmi, 32 açık ve
bir varsayım kaydı var.

[60 modülün tamamı](site/content/proof_lessons.tsv) için ispat fikri ve
matematiksel adımlar iki dilde yeniden yazıldı. Lean görünümü seçilen
bildirimi, tek adımı ve değişen hedef ifadesini öne alır. Kaynak kodu,
yerel bağlam ve alt dönüşümler açılabilir. Kod ve çalışma notları AI
desteğiyle düzenlendi. WSL’de Lean 4.19.0 ile `lake build` başarılı oldu.
Chromium’da her iki dilde 60 ispat sayfası, 130 bildirim ve 13 haftalık
föy sayfası, ayrıca RSA’nın canlı çalıştırma akışı, haftalık PDF ve
mobilde sabit terminal doğrulandı.

## GitHub Pages yayını

[CryptoLean](https://mozgor19.github.io/crypto-lean/) HTTPS üzerinden
yayında. GitHub Pages, `gh-pages` dalının kökünden yayın yapar. İlk yayın
`4565a85`, `1dd44ec` sürümünün WSL’de üretilen statik dosyalarını içerir.
İspat sayfaları, derlemede kaydedilen Lean hedefleri ve mevcut PDF’ler
yayındadır. Canlı Lean ve isteğe bağlı yeni PDF için yerel sunucu kullanılır.
Site güncellendiğinde `build/site/` içeriği yeniden yayın dalına gönderilir.
