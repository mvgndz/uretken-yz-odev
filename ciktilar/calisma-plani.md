> Nihai ürün. Claude (Sonnet) ile iyileştirilmiş Prompt 1 kullanılarak 17.12.2026'da üretildi.

**14 Günlük SQL Final Planı (SQLite)**

Başlamadan [DB Browser for SQLite](https://sqlitebrowser.org) kur. İlk 13 günde tek bir senaryo üzerinde ilerle: **kütüphane** (üye, kitap, ödünç).

|Gün|Konu|90 dk dağılımı|Uygulama görevi|"Bitti sayılır" ölçütü|
|---|---|---|---|---|
|1|ER modeli|30 konu, 50 çizim, 10 tekrar|Kütüphane ER şeması|1:1, 1:N, M:N'yi örnekle anlatırsın|
|2|Anahtarlar|30/50/10|PK ve FK'leri belirle|Her FK'nin nereye gittiğini söylersin|
|3|1NF-2NF|40/40/10|Dağınık ödünç listesini düzelt|Kısmi bağımlılığı bulursun|
|4|3NF|30/50/10|Listeyi 3NF'ye getir|Geçişli bağımlılığı açıklarsın|
|5|DDL|25/55/10|3 tablo oluştur (`PRAGMA foreign_keys=ON`)|Tablolar hatasız kurulur|
|6|DML + WHERE|20/60/10|30 satır ekle, 10 sorgu yaz|UPDATE/DELETE'i WHERE ile yazarsın|
|7|**Ara deneme**|60 sınav, 30 analiz|10 soru: gün 1-6|En az 7/10|
|8|INNER JOIN|25/55/10|8 iki tablolu sorgu|6'sı bakmadan doğru|
|9|LEFT ve çoklu JOIN|25/55/10|Hiç ödünç alınmamış kitapları bul|`IS NULL` mantığını anlatırsın|
|10|GROUP BY|25/55/10|COUNT, AVG ile 8 sorgu|Üye başına ödünç sayısı doğru çıkar|
|11|HAVING|25/55/10|6 filtreli rapor|WHERE-HAVING farkını açıklarsın|
|12|Transaction|35/45/10|BEGIN, COMMIT, ROLLBACK dene|ACID'i ve geri almayı gösterirsin|
|13|Karma tekrar|20 hata, 60 soru, 10 özet|Yanlışlarını yeniden çöz|Tek sayfalık kopya özetin hazır|
|14|**Genel deneme**|70 sınav, 20 analiz|Yeni senaryo (hastane): ER'den sorguya|En az %75|

**Çalışma kuralları**

- Kodu kopyalama, elle yaz.
- Sorguyu çalıştırmadan önce sonucunu tahmin et.
- Bir **hata defteri** tut: hata, nedeni, doğrusu.
- Ölçütü tutturamazsan ertesi günün ilk 20 dakikasını o konuya ayır.
- Sınav kâğıt üzerindeyse 8. günden itibaren her gün 2 sorguyu elle yaz.

**Deneme soruları için** bana şunu yazabilirsin: *"7. gün denemesini hazırla, 10 soru, cevapları ben bitirince ver."*

Hocanın çıkmış soruları veya ders notları varsa gönder, planı ona göre ayarlayayım. Sınavın **test mi, klasik mi, bilgisayarda mı?**
