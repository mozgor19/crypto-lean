# COMP 443 teorem ve iddia envanteri

Kaynak eşlemesi [Kaynaklar.md](Kaynaklar.md) dosyasındadır. PDF numarası fiziksel sayfayı gösterir. KL 2025 EPUB için kalıcı bölüm/teorem numarası kullanılır. Satırlar kaynak sırasındadır. Kitaptaki alt lemmalar ana sonuçla aynı satırda yer alabilir. Açık anahtar slayt seti, Week 9–11 konularını kapsayan tek dosyadır.

**K** kitapta ispat veya hesap, **S** slaytta/örnek çözümünde ispat, **Ö** ispat özeti, **Y** yerel materyalde ispat saptanmadı, **A** açık güvenlik varsayımı, **H** çözümü verilmeyen alıştırma. Kod ve rapor durumları [PROGRESS.md](../PROGRESS.md) dosyasındadır.

## Lecture 01 — Giriş

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L01.01 | Shift/Caesar çözme, şifrelemenin tersidir | PDF 9–17 / slayt 5–6; Week1 s. 2 soru 4; KL §1.2–1.3, H |
| L01.02 | Yerine koyma şifresinde ters permütasyon doğruluğu | PDF 18–21 / slayt 7; Week1 s. 2 soru 4; KL §1.2–1.3, H |
| L01.03 | Vigenère’in konuma göre kaydırmaları terslenebilir | PDF 22–25 / slayt 8; KL §1.3, Ö |
| L01.04 | Karakter yerine koyma, karakter eşitliklerini ve yeniden etiketlenmiş frekansları korur | PDF 18–25 / slayt 7–8; KL §1.3, Ö |
| L01.05 | Bayes kuralı ve birleşim sınırı | Week1 s. 1–2; KL A.7–A.8, K |
| L01.06 | Doğum günü çakışma olasılığı ve iki yönlü sınırlar | Week1 s. 1–2 soru 6; KL A.15, K |
| L01.07 | Sabit anahtarlı Caesar’da açık metin tekil belirlenir; kaydırmalı şifrede 26 aday anahtar vardır | PDF 9–17 / slayt 5–6; KL §1.3, Ö |
| L01.08 | Olasılıkla ilgili arka plan: beklentinin doğrusallığı, Markov, Chebyshev, bağımsız örneklemede çoğunluk hatası | Week1 s. 1; KL §A.3, A.9–A.14; K, Chernoff için başvurulan sonuç |
| L01.09 | Entropi, min-entropi ve karşılıklı bilgi tanımları | Week1 s. 2 soru 5, H; nicel sonuç ayrıca belirtilmemiş |

## Lecture 02 — Kusursuz gizlilik

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L02.01 | Pozitif olasılıklı koşullandırmada ardıl-öncül eşitliği iff ters koşullu eşitlik | PDF 4–6 / slayt 4–5; KL §2.1, K |
| L02.02 | Her öncül için kusursuz gizlilik iff tüm mesajlarda aynı şifreli metin dağılımı | PDF 7–9 / slayt 6; KL Lemma 2.5, K |
| L02.03 | Aynı şifreli metin dağılımı iff sınırsız EAV ayırt ediciler için tam yarım başarı | PDF 10–15 / slayt 7; KL Lemma 2.7 ve alıştırma 2.6, H |
| L02.04 | OTP doğruluğu, her mesaj/şifreli metin için tek anahtar, kusursuz gizlilik | PDF 16–18 / slayt 8; Week2 s. 2 soru 4; KL Teorem 2.10, K |
| L02.05 | Kusursuz gizlilikte anahtar uzayı mesaj uzayından küçük olamaz | PDF 19–20 / slayt 9; KL Teorem 2.11, K; Sample-Final-sol s. 4 soru 2 |
| L02.06 | Eşit uzay boyutlarında Shannon karakterizasyonu | PDF 21–22 / slayt 10; KL Teorem 2.12, K |
| L02.07 | OTP anahtar tekrarı altında şifreli metinlerin XOR’u açık metinlerin XOR’udur | PDF 23 / slayt 11; KL §2.2, K |
| L02.08 | Vigenère iki harfli ve iki periyotlu örneğinde tam ayırt edilemezlik sağlanmaz | KL Örnek 2.8, K |
| L02.09 | Anahtar üretimi için düzgün rastgele bitler ve şifreleme rastgeleliğini anahtara taşıma | PDF 3 / slayt 3; KL 2.1–2.2 alıştırmaları, H |
| L02.10 | Önceden belirli/yanlı ya da tekrar kullanılan anahtarlarda OTP örnekleri | Week2 s. 2 soru 5–6, H |

## Lecture 03 — Simetrik şifreleme

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L03.01 | İhmal edilebilir fonksiyonların toplamı ve polinomla çarpımı | PDF 3–9 / slayt 3–4; KL Önerme 3.6, K |
| L03.02 | EAV ayırt ediciliği, tahmin avantajı ve semantik güvenlik eşdeğerlikleri | PDF 12–18 / slayt 7–9; KL Teorem 3.10, 3.11, 3.13, K |
| L03.03 | PRG + XOR ⇒ tek şifreli metin için EAV güvenliği | PDF 26–27 / slayt 15–16; KL Teorem 3.16, K |
| L03.04 | Tek mesaj EAV çok mesajı gerektirmez; deterministik doğru şifreleme çok mesajda gizlilik sağlamaz | PDF 28–30 / slayt 17; Week3 s. 2 soru 4; KL Önerme 3.19, Teorem 3.20, K |
| L03.05 | CPA ⇒ EAV; deterministik doğru şifreleme CPA sağlamaz | PDF 32–34 / slayt 19–20; Week4 s. 2 soru 2; KL §3.4.2, K |
| L03.06 | Tek şifreli metin CPA iff çoklu CPA | PDF 34 / slayt 20; KL Teorem 3.23, ileri yönün ispatı alıştırma, H |
| L03.07 | Doğum günü sınırı altında PRP ⇒ PRF | PDF 37 / slayt 23; KL Önerme 3.26, Ek A.16, K |
| L03.08 | Rastgele girdili PRF maskesi ⇒ CPA güvenliği | PDF 35–36 / slayt 21–22; KL Teorem 3.29, K |
| L03.09 | ECB eşit blok örüntüsünü korur; CBC ve rastgele CTR için CPA güvenliği; OFB güvenliği | PDF 38–40 / slayt 24–26; KL §3.6, Teorem 3.32 ve 3.33 K, OFB Y |
| L03.10 | PRF maskeli şifrenin CCA oyununda bit değiştirme ile ayırt edilmesi; modların değişim etkileri | PDF 43 / slayt 28; KL §5.1, S ve K; Week4 s. 2 soru 8–10 ve KL 3.29–3.30 alıştırmaları H |
| L03.11 | Belirli zayıf şifreleme ve anahtar kendisiyle şifreleme örnekleri | Week3 s. 2 soru 7 H; Sample-Midterm-sol s. 5–7 S |
| L03.12 | Küçük mesaj uzayında üçten ikiye EAV indirgemesi; iki mesajdan üçe dönüşüm | Sample-Midterm-sol s. 4 soru 2 S, KL §3.2 |

## Lecture 04 — MAC, özetleme ve CCA

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L04.01 | Kanonik doğrulamalı güvenli deterministik MAC ⇒ güçlü MAC | PDF 5–8 / slayt 5–6; KL Önerme 4.4, K |
| L04.02 | PRF ⇒ sabit uzunluklu MAC | PDF 8 / slayt 6; KL Teorem 4.6, K |
| L04.03 | Naif blok birleştirme yöntemlerinin karşı örnekleri; kimlikli/sıralı bloklardan değişken uzunluklu MAC | PDF 9–13 / slayt 7–8; KL §4.3, Teorem 4.8, K |
| L04.04 | Sabit uzunluklu/prefix-free CBC-MAC güvenliği ve uzatma karşı örneği | PDF 14 / slayt 9; Week5 s. 2; KL Teorem 4.10–4.12, İddia 4.13, K |
| L04.05 | Çakışma direnci ⇒ ikinci ön-imge direnci (aynı rastgele hedef deneyi); ön-imgeye geçiş için alan ve örnekleme koşulları | PDF 15–19 / slayt 10–12; Week5 s. 1–2; KL §6.1, Ö |
| L04.06 | Merkle–Damgård’da uzunluk kodlamasıyla çakışma indirgemesi | PDF 20 / slayt 13; Week5 s. 2 soru 12; KL Teorem 6.4, K |
| L04.07 | Özetle-sonra doğrula: çakışma direnci + MAC ⇒ değişken uzunluklu MAC | Week5 s. 1, KL Teorem 6.6, K |
| L04.08 | CCA + bütünlük karakterizasyonu; CPA + güçlü MAC ile encrypt-then-authenticate | PDF 21–26 / slayt 14–17; KL Teorem 5.5, 5.7 ve İddia 5.8, K |
| L04.09 | Alternatif iki bileşim için evrensel güvenlik iddialarının karşı örnekleri | PDF 24–26 / slayt 16–17; KL §5.3.1, K |
| L04.10 | Sıkıştıran hash’te jenerik çakışma ve ön-imge sınırları, yinelemeli çakışma lemmaları | PDF 16 / slayt 11; KL §6.4, İddia 6.10, K |
| L04.11 | XOR tabanlı iki bloklu MAC ve hatalı anahtar paylaşımı örnekleri | Week5 s. 2 soru 5–7, H |
| L04.12 | İsteğe bağlı tek kullanımlık MAC ve evrensel hash sonuçları | Week5 s. 1; KL §4.6, Teoremler 4.21, 4.22, 4.25, 4.26, K |

## Lecture 05 — Slayt bulunamadı

Bağımsız konu eşlemesi doğrulanmadı. Week5'in kanıtları mevcut Lecture 04 destesine bağlandı.

## Lecture 06 — Tek yönlülük ve indirgemeler

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L06.01 | Bağımsız bileşen ekleme OWF özelliğini korur; Goldreich–Levin hard-core bit | PDF 7 / slayt 6; Week6 s. 2 soru 9; KL Teorem 8.5, 8.11, Önerme 8.12–13, 8.16 ve İddia 8.14–15, 8.17, K |
| L06.02 | OWP ve hard-core bit ⇒ bir bit genişleten PRG | PDF 8–9 / slayt 7; KL Teorem 8.6, 8.18, K |
| L06.03 | Bir bit genişleten PRG ⇒ polinom genişleme | PDF 9–13 / slayt 7–9; Week6 s. 2 soru 10; KL Teorem 8.7, 8.19, K |
| L06.04 | PRG ⇒ PRF (GGM) | PDF 14 / slayt 10; KL Teorem 8.8, 8.21, K |
| L06.05 | Feistel turu terslenebilir; PRF ⇒ 3 tur PRP, 4 tur güçlü PRP | PDF 15 / slayt 11; KL Teorem 8.9, 8.22, 8.24, K |
| L06.06 | OWF ⇒ PRG (HILL); OWF ⇒ simetrik kimlik doğrulama ve şifreleme | PDF 16 / slayt 12; KL Teorem 8.25–26; HILL ispatı bu kitapta yok, Y, diğerleri bileşim |
| L06.07 | PRG ⇒ OWF ve yeterli genişlemeli EAV şifreleme ⇒ OWF | PDF 17–18 / slayt 13–14; KL Önerme 8.27–28, K |
| L06.08 | Güvenli MAC ⇒ OWF | PDF 17 / slayt 13; KL §8.7 ilgili alıştırma, H |
| L06.09 | Hesaplamalı ayırt edilemezliğin verimli dönüşüm ve çoklu örnek altında korunması; hibrit zincir | PDF 11–13,19–20 / slayt 9,15–16; KL §8.8 ve Teorem 8.31, K |
| L06.10 | Sınavdaki PRG/PRF varyantlarının indirgemeleri ve karşı örnekleri | Sample-Midterm-sol s. 2–3 soru 1; Sample-Midterm-sol-1d s. 1, S |

## Lecture 07–08 — Sayı teorisi (Week7-8 üzerinden)

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L07.01 | Bölme algoritması, Bézout, Öklid lemmaları, modüler ters iff aralarında asallık | Week7-8 s. 1–2; KL 9.1–9.4, 9.7, B.6, B.8–B.9, K |
| L07.02 | Grup birimi ve ters tektir, sağ sadeleştirme | Week7-8 s. 1–2; KL Lemma 9.13, Sample-Final-sol s. 3 soru 1, K/S |
| L07.03 | Sonlu grupta Lagrange, üs indirgeme, aralarında asal üslerin permütasyon olması, Euler sonucu | Week7-8 s. 1–2; KL Teorem 9.14, Sonuç 9.15, 9.17, 9.21–9.22, K |
| L07.04 | Birimler grubu, totient formülü ve Çin kalan teoremi | Week7-8 s. 1–2; KL Önerme 9.18, Teorem 9.19, 9.24, K |
| L07.05 | Asal çarpana göre art arda mod alma, modüler hesap örnekleri | Week7-8 s. 2–3 sorular 1–2; KL §9.1.2, H |
| L08.01 | Eleman mertebesi ve üslerin eşliği; asal mertebeli grupların döngüselliği, asal modda birimler | Week7-8 s. 1–2; KL 9.53–9.57, §B.3; asal mod döngüselliği kitapta başvurulan sonuç |
| L08.02 | RSA üslerinin tersliği, RSA terslemenin faktörleme ile ilişkisi | Week7-8 s. 1–2; KL §9.2, 9.22, 9.50–9.51, K |
| L08.03 | Miller–Rabin ve tanık sayısı | Week7-8 s. 1; KL 9.32–9.43; asal dağılımı kaynak sonucu, Miller–Rabin K |
| L08.04 | DLog/CDH/DDH ilişki yönleri, asal mertebeli alt grup inşası ve ayrık log tabanlı hash | Week7-8 s. 1–3; KL 9.65–9.66, 9.79 ve §9.3, K/Ö |
| L08.05 | Faktörleme, RSA, DLog, CDH ve DDH zorlukları | Week7-8 s. 1–3; KL §9.2–9.3, A |

## Lecture 09 — Açık anahtar, imzalar ve anahtar değişimi

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L09.01 | DH doğruluğu ve DDH altında pasif güvenlik; aktif güvenlik ayrımı | PDF 7–10 / slayt 4–6; Week9 s. 2; KL Teorem 11.3, K |
| L09.02 | Açık anahtarda EAV ⇒ CPA, deterministik şema güvensizliği, tekten çokluya ve uzunluğa genişletme | PDF 11–13 / slayt 7–9; KL 12.3, 12.4, 12.6–12.7, K |
| L09.03 | Hibrit KEM/DEM güvenliği CPA ve CCA için uygun varsayımlarla | PDF 14–15 / slayt 10; Week10 s. 2 soru 6; KL 12.12, 12.14, K |
| L09.04 | Ders kitabı RSA doğruluğu, deterministik gizlilik başarısızlığı ve slaytlardaki sayı teorisi karşı örnekleri | PDF 16–23 / slayt 11–12; KL §9.2, §12.5, Ö/K |
| L09.05 | Düzgün sonlu grup elemanının bir sabitle çarpılması dağılımı korur | PDF 24 / slayt 13; KL Lemma 12.15, S/K |
| L09.06 | ElGamal doğruluğu ve DDH altında CPA güvenliği | PDF 25–26 / slayt 14–15; Week10 s. 2 soru 8; KL Teorem 12.18, S/K |
| L09.07 | TDP + hard-core bit ⇒ tek bit güvenli açık anahtar şifreleme | PDF 29–30 / slayt 17–18; KL Teorem 15.3, 15.5, K; Sample-Final-sol s. 5 atıf |
| L09.08 | Ders kitabı RSA imza doğruluğu ve varoluşsal sahtelenebilirlik | PDF 35–36 / slayt 21; KL §13.4.1, S/K |
| L09.09 | Çakışma dirençli hash-and-sign | PDF 37 / slayt 22; Week11 s. 2 soru 4; KL Teorem 13.4, K |
| L09.10 | Lamport tek kullanımlık imzalar ve durumlu/durumsuz genişletme | PDF 38–41 / slayt 23–26; KL 14.10–14.11, 14.13, 14.15–14.16, K; slayt sonraki inşaların bir kısmını atlıyor |
| L09.11 | XOR anahtar değişimi doğruluğu ve pasif gizlilik başarısızlığı | Week9 s. 2 soru 5, H |
| L09.12 | RSA-PKCS güvenlik yorumları ve OAEP koşullu ROM sonuçları | PDF 23 / slayt 12; KL §12.5.3, §12.5.5; slayttaki genel PKCS güvenlik iddiası Y, OAEP için tam koşullar alt bölüme bağlı |
| L09.13 | RSA örneklerindeki yeniden rastgeleleştirme, PRF ve hash karşı örnekleri | Sample-Final-sol s. 4,6 soru 2 ve 4, S |

## Lecture 10–12 — Bağımsız slaytlar bulunamadı

Week10 ve Week11 için yukarıdaki Lecture 09 satırları geçerlidir. Dönemsel slayt 12 kapsamı doğrulanmadı. Week12 ROM konusu aşağıdaki Lecture 13 setindedir.

## Lecture 13 — Rastgele oracle

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| L13.01 | Sonlu girişte tembel örnekleme ile baştan düzgün fonksiyon seçmenin aynı transcript dağılımını vermesi | PDF 6–16 / slayt 5; KL §6.5, Ö |
| L13.02 | ROM içinde OWF, çakışma direnci ve gizli önekli PRF | PDF 26–27 / slayt 10; KL §6.4–6.5, kısmi Ö; birleşik üç iddia için tam ispat saptanmadı |
| L13.03 | RSA tabanlı ROM KEM/şifreleme ve oracle sorgu olayı indirgemesi | PDF 28–29 / slayt 11; KL Teorem 12.35, 12.38 ve İddia 12.39, K; 12.35 ROM gerektirmeyen §12.5.3 sonucudur |
| L13.04 | Hashed ElGamal, CDH ve gap-CDH altında ROM CPA/CCA sonuçları | Week12 s. 1; KL 12.20–12.22, 12.24; 12.20 standart modelde, 12.22 ispatı 12.38'e atıf niteliğinde |
| L13.05 | RSA-FDH, RSA varsayımı altında ROM EUF-CMA | PDF 30 / slayt 12; Week12 s. 2 soru 2; KL Teorem 13.7, K |
| L13.06 | ROM güvenliği genel olarak somut hash örneklemesine aktarılmaz | PDF 22–25 / slayt 7–9; KL §6.5, Y (literatüre işaret) |
| L13.07 | ROM/PRF ve çakışma/ön-imge direnci ikameleri | Week12 s. 2 soru 3, H; model ve deney uyumu gerekir |

## İleri ders konuları — Week13 ve Week14 (slayt bulunamadı)

| Kimlik | Matematiksel sonuç | Kaynak ve ispat |
| --- | --- | --- |
| W13.01 | Paillier izomorfizmi, doğruluk, homomorfizma ve DCR altında gizlilik | Week13 s. 1–2; KL 15.6–15.9, 15.13, K; DCR A |
| W13.02 | Shamir'de polinom kök sınırı, interpolasyon, eşik doğruluğu ve gizlilik | Week13 s. 1 ek okuma; KL §15.3, 15.15, K |
| W13.03 | Asal ve bileşik modda karekökler; Legendre/Jacobi çarpımsallığı | Week13 s. 1; KL 15.16–15.17, 15.19–15.21, 15.23–15.25, K |
| W13.04 | Goldwasser–Micali doğruluğu, XOR homomorfizması ve QR indirgemesi | Week13 s. 1–2; KL §15.4, Teorem 15.29, K; QR A |
| W13.05 | Rabin kareköklerinin faktörlemeye indirgenmesi, Blum tekillik, trapdoor ve CPA sonucu | Week13 s. 1–2; KL 15.35–15.38, 15.40, K; faktörleme A |
| W14.01 | Eliptik eğri grup işlemi, çiftleme/toplama formülü, Hasse sınırı | Week14 s. 1; KL §9.3.4, 9.70 ve 9.72, formül Ö, Hasse Y |
| W14.02 | Bilineer eşleme özellikleri ve uygulamaları | Week14 s. 1 MC §5.1–5.5, yerel kitap yok; detaylı kanıt kapsamı doğrulanmadı |


## Yerel ispatı bulunmayan veya yalnız dışarıya atıf yapılan sonuçlar

| Kimlik | Dersteki durum |
| --- | --- |
| L02.03, L02.09 | KL 2.6 ve 2.1–2.2 sonuçları alıştırma olarak bırakır. Lean raporlarındaki ispatlar bu proje kapsamında yazıldı. |
| L03.06 | Çoklu CPA yönü KL Teorem 3.23 olarak verilir ve ispatı alıştırmaya bırakılır. |
| L03.09 | CBC ve CTR için KL 3.32–3.33 kullanılır. OFB için kaynak güvenliği belirtir ve ispat vermez. |
| L06.06, L06.08 | Genel OWF'den PRG'ye HILL sonucu kitaptaki ispat kapsamının dışındadır. Güvenli MAC'ten OWF yapımı yerel ders kaynaklarında alıştırma düzeyindedir. |
| L08.01, L08.03 | Asal modun çarpımsal grubunun döngüselliği ve asal sayı dağılımı için KL dış sonuca başvurur. |
| L09.12 | Slayttaki genel RSA-PKCS CPA yorumu güvenlik inancıdır. OAEP sonucu ilgili ROM ve şema koşullarına tabidir. |
| L13.02, L13.06 | ROM primitiflerinin tamamı için ayrıntılı tam ispat verilmez. ROM örnekleme karşı örneği dış literatüre atıftır. |
| W14.01, W14.02 | Hasse sınırının ispatı yerel KL kapsamında yoktur. Bilineer eşlemeler için atanan MC kitabı elde değildir. |

\`H\` ve \`Y\` etiketleri kaynak durumudur. Yeni bir Lean ispatı eklenirse kaynak etiketinin anlamı değişmez. \`A\` etiketli zorluk iddiaları ve DDH, PRG, PRF, RSA, DCR gibi güvenlik hipotezleri tanındıkları oyunda koşul olarak kalır.
