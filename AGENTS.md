# COMP 443 çalışma kuralları

- Bütün indirme, kurulum ve derlemeleri WSL içinde yap. Windows ana sistemine yazılım, paket veya uzantı kurma. Windows çalıştırılabilirlerini ve kurulum araçlarını kullanma. Windows dosyalarını değiştirme. Mümkünse WSL araçlarını proje içindeki yok sayılan `.tools/` dizinine kur.
- Git işlemlerini yalnızca bu çalışma ağacında yap. İzin verilen tek GitHub deposu `https://github.com/mozgor19/crypto-lean`. Önce çalışma ağacını incele, mevcut dosya ve değişiklikleri koru. `sources/` kaynaklarını Git'e ekleme. Küçük ve anlamlı commit'ler oluştur.
- Önce Lecture 1'den başlayarak kaynak ve teorem envanterini çıkar. PDF sayfasını ve basılı slayt numarasını ayır. Week föylerindeki baskı numaralarını ve kitap bölümlerini çapraz kontrol et. Kaynak ispatı, ispat özeti, ayrı kaynakta ispat, ispatı saptanmayan iddia ve kriptografik varsayımı açıkça belirt.
- İspatları bağımlılık sırasıyla yaz. Her ispatı `CryptoLean/LectureXX/KisaIspatAdi/Proof.lean` ve Türkçe `Report.tex` ile kaydet. Gerekirse sade ve tutarlı bir `View.html` ekle. Ortak tanımları ve lemmaları ortak modüllerde tut.
- Her raporda kaynak dosyasını, PDF sayfasını/slaytı, kitap referansını, matematiksel ifadeyi, varsayımları, sezgiyi, matematiksel ve Lean ispat adımlarını, bağımlılıkları, araç sürümlerini ve doğrulama kayıtlarını ver.
- `sorry`, `admit` ve sonucu varsayan ek aksiyomlar kullanma. Kriptografik varsayımları açık hipotez olarak modelle. `#print axioms` çıktısını her teorem için incele. Başarılı gerçek derleme olmadan doğrulandı durumunu verme.
- Sabitlenmiş araç sürümlerini, envanteri ve `PROGRESS.md` ilerleme kaydını güncel tut. Derlenmiş ispatları indeksle ve toplu Türkçe LaTeX/PDF raporu üret.
- Dersin akademik dürüstlük ve dönemsel AI kurallarını denetle. AI katkısını belgele. Bu repo bağımsız çalışma materyali içindir.

- Uygulama kararlarını çalışma sırasında ver. Eksikleri ve engelleri ilerleme kaydına yaz ve bağımsız adımları sürdür.
