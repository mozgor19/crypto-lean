# Kaynaklar ve ders kuralları

Başlangıçta `main` doğmamıştı ve yalnızca `sources/` izlenmiyordu. `origin` kullanıcı tarafından belirtilen depodur. `git ls-remote --symref origin HEAD` başarıyla tamamlandı ve referans döndürmedi. WSL2 çekirdeği `6.18.58.1-microsoft-standard-WSL2`. Kaynakların içeriği yerelde tutuldu.

Slayt dosya numarası `LectureXX` kimliğidir. Week numarası bağımsız bir dizidir. Örneğin Lecture 04 içeriği Week 05'e, Lecture 13'ün ROM içeriği Week 12'ye denk gelir. Eksik slayt numaralarında kesin ders-slayt eşlemesi verilmedi. PDF sayfa numaraları 1'den başlar. Beamer katmanları nedeniyle birkaç PDF sayfası aynı basılı slayt numarasına karşılık gelir.

| Slayt PDF | PDF sayfası | Bağlam |
| --- | ---: | --- |
| COMP443-1intro-screen.pdf | 49 | Week1 |
| COMP443-2shannon-screen.pdf | 23 | Week2 |
| COMP443-3symmetricencryption-screen.pdf | 44 | Week3–4 |
| COMP443-4mac-screen.pdf | 27 | Week5 |
| COMP443-6owf-screen.pdf | 20 | Week6 |
| COMP443-9publickey-screen.pdf | 42 | Week9–11 |
| COMP443-13randomoracle-screen.pdf | 31 | Week12 |

Lecture 05, 07, 08, 10, 11, 12 ve 14 için aynı numarayı taşıyan slayt dosyası bulunmadı. 07–08'in sayı teorisi, 09–11'in açık anahtar ve 13–14 haftalarının ileri konu kapsamı aşağıdaki föylerden izlenebilir. 05 veya 12 numaralı slaytın kapsamı belirlenemedi.

KL = Jonathan Katz ve Yehuda Lindell, *Introduction to Modern Cryptography*, üçüncü baskının 2025 güncellemesi, CRC Press, DOI 10.1201/9781003398134, yerel EPUB. Bölüm ve numaralı önermeler bu sürümden denetlendi. Week föylerindeki ED1 ve ED2 numaraları diğer baskılara ait olduğu için ED3 bölüm karşılığı kullanıldı.

| Week PDF | Okuma referansı (PDF s. 1, Week7-8 için s. 1–2) | Önerilen ED3 alıştırmaları |
| --- | --- | --- |
| Week1 | KL §1.1–1.4, Ek A. Lecture 01 son slaytı ayrıca Ek B ve HAC 2–3 | 1.5–1.8 |
| Week2 | KL §2.1–2.4 | 2.1–2.3, 2.6, 2.11, 2.13–2.15, 2.17–2.19 |
| Week3 | KL §3.1–3.4.1 | Week4 ile ortak liste |
| Week4 | KL §3.4.2, §3.5–3.6 | Bölüm 3, s. 1'deki liste |
| Week5 | KL §4.1–4.4, Bölüm 5 (§5.3.2 hariç), §6.1–6.4. İsteğe bağlı §4.6, §6.6 | 4.5–4.7, 6.1, 6.2, 6.11 |
| Week6 | KL §8.1–8.2, §8.3.1, §8.4–8.5, §8.7–8.8. Slayttaki Feistel için ayrıca §8.6 | 8.1, 8.2, 8.8, 8.11, 8.14, 8.15, 8.21 |
| Week7-8 | KL §9.1–9.4, Ek B ile algoritmik tamamlayıcı | 9.1, 9.3–9.9, 9.14, 9.19, 10.1, 10.3, 10.7 |
| Week9 | KL Bölüm 11 | 11.1–11.4 |
| Week10 | KL §12.1–12.5 (§12.4.3–4, §12.5.4–5 hariç), §15.1 | 12.1, 12.2, 12.4, 12.6, 12.8, 12.18, 12.19 |
| Week11 | KL Bölüm 13 (§13.4.2 hariç) | 13.9, 14.2, 14.4, 14.5 |
| Week12 | KL §6.5, §12.4.3–4, §12.5.4–5, §13.4.2. Föy öncelikle elde olmayan ED1 Bölüm 13'ü önerir | ED1 Bölüm 13 |
| Week13 | KL §15.2, §15.4–15.5. Ek kaynak olarak Shamir makalesi ve ED2 §13.3 (yerel ED3 §15.3) | Bölüm 15 |
| Week14 | Föyde “MC book” §5.1–5.5. Bu kitap yerel koleksiyonda yok. KL §9.3.4 ve §9.4 ilişkili destek | MC Bölüm 5, s. 1'deki liste |

`Sample-Midterm.pdf` ve `Sample-Midterm-sol.pdf` sekiz, `Sample-Midterm-sol-1d.pdf` bir sayfa. `Sample-Final.pdf` ve `Sample-Final-sol.pdf` altı sayfa. Soru föyleri ve çözümler, envanterdeki sürümlere kaynak denetimi için kullanılır. Soruların varlığı ispatın varlığını göstermez.

## Akademik dürüstlük ve üretken AI

- `COMP443-1intro-screen.pdf`, PDF s. 49 / slayt 17, kopya için F ve ikinci şans verilmemesi uyarısını içeriyor. `Sample-Midterm.pdf` ve `Sample-Final.pdf` PDF s. 1, teslimi üniversitenin öğrenci davranış kurallarına ve ders izlencesine bağlıyor.
- [Dersin kamuya açık ana sayfasında](https://sites.google.com/a/ku.edu.tr/comp443/) güncel döneme özgü bir AI hükmü veya erişilebilir tam izlence bulunamadı. [Kaynak sayfası](https://sites.google.com/a/ku.edu.tr/comp443/resources) video klasörünün erişimini üniversite öğrencileriyle sınırlıyor. Bu yüzden dönemsel AI izni doğrulanamadı.
- [Koç Üniversitesi öğrenci AI rehberi](https://it-test.ku.edu.tr/en/use-of-generative-ai/students/) ders izlencesi aksini belirlemedikçe geçerli olduğunu belirtiyor. Öğrenme desteğine izin veriyor, AI çıktısının doğrudan kopyalanmasını yasaklıyor ve kullanımın açıklanmasını istiyor. [Üniversitenin örnek kullanım rehberi](https://help.ku.edu.tr/ithelp/example-ai-use-scenarios-at-koc-university) öğrenci kullanımını öğretim elemanı kurallarına bağlıyor. [Kurumsal araç politikası](https://help.ku.edu.tr/ithelp/use-of-software-or-services-with-ai-features) genel amaçlı ChatGPT kullanımının kurumsal veri paylaşımını kapsamadığını belirtiyor.
- Bu depo, AI desteğiyle oluşturulan bağımsız formalizasyon ve kaynak incelemesidir. Ders teslimi statüsü yoktur. Raporlar ve Lean kodu hazırlanırken OpenAI Codex kullanıldı.

## Örnek sınavların izleri

| Çözüm sayfaları (PDF) | Envanter |
| --- | --- |
| Sample-Midterm-sol s. 2–3, soru 1; Sample-Midterm-sol-1d s. 1 | L03.03, L03.08, L06.10 |
| Sample-Midterm-sol s. 4, soru 2 | L03.02, L03.12 |
| Sample-Midterm-sol s. 5–7, soru 3–4 | L03.11 |
| Sample-Final-sol s. 2–3, soru 1 | L07.01–L07.04 |
| Sample-Final-sol s. 4, soru 2 | L02.05, L03.09, L09.13 |
| Sample-Final-sol s. 5, soru 3 | L09.07, L13.05 |
| Sample-Final-sol s. 6, soru 4 | L09.13 |
