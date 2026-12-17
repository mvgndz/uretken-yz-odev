# Karşılaştırma ve doğrulama

## A. İlk prompt ve iyileştirilmiş prompt (Prompt 1, Claude, 17.12.2026)
Ham çıktılar: [ilk](ciktilar/ham-cevaplar/p1-ilk-claude.md), [iyileştirilmiş](ciktilar/calisma-plani.md)

| Ölçüt | İlk prompt | İyileştirilmiş prompt |
|---|---|---|
| Süre varsayımı | 4 hafta (kendisi uydurdu) | 14 gün (istenen) |
| Günlük süre | 70 dk'lık genel düzen | Her gün 90 dk, görev bazında bölünmüş |
| Ayrıntı | Haftalık 4 satır | Günlük 14 satır |
| Başarı ölçütü | Haftalık, genel | Her gün için ayrı, çoğu ölçülebilir |
| Deneme sınavı | Son haftada 2 deneme, günü belirsiz | 7. ve 14. gün, geçme barajıyla |
| Kapsam | İstenmeyen konular da var (indeks, view, SQL injection) | Verilen konu listesine bağlı kaldı |
| Kaynak | 4 site linki | Yalnızca DB Browser for SQLite |

**Sonuç:** İlk cevap fena değil ama süreyi ve kapsamı tahmin etmek zorunda kaldı. İkinci cevap doğrudan uygulanabilir.

## B. Aynı prompt, iki farklı araç: Claude ve Gemini
Prompt: promptlar.md içindeki **1 numaralı iyileştirilmiş prompt**. Gemini değerlendirmesi, [ekran görüntüsünde](ekran-goruntuleri/02-gemini-iyilestirilmis-prompt.png) görünen bölüme (giriş ve ilk günler) dayanır.

| Ölçüt | Claude | Gemini |
|---|---|---|
| İstenen 5 sütun | Var | Var |
| Süre dağılımı | Kısa yazım (30/50/10) | Daha açıklayıcı (30 dk teori, 40 dk çizim, 20 dk tekrar); 1-4. günlerin her biri 90 dk |
| Örnek senaryo | Kütüphane | E-ticaret, sonra öğrenci/ders/not listesi |
| Normalizasyona ayrılan süre | 2 gün (3. ve 4. gün) | 1 gün (3. gün) |
| DDL'ye geçiş | 5. gün | 4. gün |
| Başarı ölçütü | Kısa: "Kısmi bağımlılığı bulursun" | Daha teknik: kısıtların (NOT NULL, UNIQUE, CHECK) çalışması gibi |
| Kaynak / araç önerisi | DB Browser for SQLite | DB Browser for SQLite veya Python sqlite3 |
| Üslup | Doğrudan plana geçti | Rolü tekrar eden, "tam puan" vaat eden bir girişle başladı |

**Yorum:** İki araç da istenen yapıya uydu. Claude normalizasyona daha çok zaman ayırdığı için başlangıç seviyesine daha uygun; Gemini'nin görev ve süre açıklamaları daha ayrıntılı.

### Ek: İlk prompt Gemini'de de denendi
[Ekran görüntüsü](ekran-goruntuleri/01-gemini-ilk-prompt.png). Gemini de Claude gibi süreyi bilmediği için kendiliğinden **4 haftalık** plan üretti ve istenmeyen konular ekledi (ör. NoSQL ayrımı). İyileştirilmiş promptla 14 günlük, tablo biçiminde plana geçti. Yani prompt iyileştirmenin etkisi iki araçta da görüldü.

## C. Doğruluk kontrolü
Yapay zekânın ürettiği 5 SQL sorusunun çözümleri ve **iddia ettiği sonuç satırları**, SQLite'ta gerçekten çalıştırılarak karşılaştırıldı ([dogrula.py](ciktilar/dogrula.py), [sonuç](ciktilar/dogrulama-sonucu.txt)).

| Soru | Konu | YZ'nin iddiası | Çalıştırma sonucu |
|---|---|---|---|
| 1 | WHERE | 4 satır | Birebir aynı |
| 2 | INNER JOIN | 3 satır (Ali: NULL) | Birebir aynı |
| 3 | LEFT JOIN | 6 satır (Can: 0) | Birebir aynı |
| 4 | GROUP BY + HAVING | Python, 81.67 | Birebir aynı |
| 5 | Alt sorgu | 3 satır | Birebir aynı |

**Dikkat çeken nokta:** 4. soruda Veritabanı ortalamasını insan gözüyle (90+60+NULL)/3 = 50 sanmak kolaydır. AVG, NULL'ları saymadığı için doğru değer 75'tir.
