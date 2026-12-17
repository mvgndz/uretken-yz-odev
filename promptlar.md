# Promptlar: ilk ve iyileştirilmiş hâlleri

İyileştirmede kullanılan formül: **Rol + Bağlam + Görev + Kısıtlar + Çıktı biçimi**

## 1. Çalışma planı (çalıştırıldı, iki sürüm de)
**İlk:**
```text
Bana veritabanı dersi için çalışma planı hazırla.
```
**İyileştirilmiş:**
```text
Sen 10 yıllık deneyimli bir veritabanı öğretim görevlisisin. Ben Yapay Zekâ Operatörlüğü önlisans öğrencisiyim, SQL'de başlangıç seviyesindeyim. Finale 14 günüm var, günde 90 dakika çalışabilirim. Konular: ER modeli, anahtarlar, normalizasyon (1NF-3NF), DDL/DML, JOIN, GROUP BY/HAVING, transaction. Ortam: SQLite. 14 günlük plan hazırla. Tablo biçiminde olsun; sütunlar: Gün, Konu, 90 dk dağılımı, Uygulama görevi, "Bitti sayılır" ölçütü. 7. gün ara deneme, 14. gün genel deneme olsun. Uydurma kaynak verme. Türkçe yaz, en fazla 500 kelime.
```
**Ne değişti:** Rol, seviye, süre, konu listesi, ortam, tablo sütunları ve uzunluk sınırı eklendi.

## 2. Konu anlatımı (tasarlandı)
**İlk:**
```text
Normalizasyonu anlat.
```
**İyileştirilmiş:**
```text
Normalizasyonu hiç bilmeyen bir önlisans öğrencisine anlat. Tek bir bozuk "siparişler" tablosuyla başla ve aynı tabloyu adım adım 1NF, 2NF, 3NF'ye getir. Her adımda önce/sonra tablosunu, çözülen problemi ve tek cümlelik ezber kuralını yaz. Sonunda cevaplarını gizlediğin 3 soru sor.
```
**Ne değişti:** Hedef kitle, tek örnek üzerinden ilerleme ve kendini test etme eklendi.

## 3. Alıştırma soruları (iyileştirilmiş sürüm çalıştırıldı ve doğrulandı)
**İlk:**
```text
SQL soruları hazırla.
```
**İyileştirilmiş:**
```text
SQLite için 5 SQL alıştırma sorusu hazırla. Önce tek bir ```sql bloğunda ogrenci(id, ad), ders(id, ad), kayit(ogrenci_id, ders_id, notu) tablolarını CREATE ve INSERT ile kur (en az 6 öğrenci; biri hiçbir derse kayıtlı olmasın, bir not NULL olsun). Sonra kolaydan zora 5 soru yaz: WHERE, INNER JOIN, LEFT JOIN, GROUP BY+HAVING, alt sorgu. Her soru için: soru, ayrı bir ```sql bloğunda çözüm, beklenen sonuç satırları. Türkçe yaz.
```
**Ne değişti:** Şema, uç durumlar (NULL, kayıtsız öğrenci) ve beklenen sonuç istendi. Böylece cevap makinede doğrulanabilir oldu.

## 4. Hata ayıklama (tasarlandı)
**İlk:**
```text
Sorgum çalışmıyor, düzelt.
```
**İyileştirilmiş:**
```text
SQLite kullanıyorum. Amacım ortalaması 75 üstü dersleri bulmak. Sorgum: SELECT ders_id FROM kayit WHERE AVG(notu) > 75; Aldığım hata: misuse of aggregate. Önce hatanın nedenini 2 cümleyle açıkla, sonra düzeltilmiş sorguyu ver, en son aynı hatayı yapmamam için bir kural yaz.
```
**Ne değişti:** Amaç, kod ve hata mesajı birlikte verildi; cevabın sırası belirlendi.

## 5. Deneme sınavı (tasarlandı)
**İlk:**
```text
Beni sınav yap.
```
**İyileştirilmiş:**
```text
Veritabanı finali için sözlü sınav yapan bir hoca ol. JOIN, GROUP BY ve normalizasyondan 10 soru sor. Soruları TEK TEK sor ve cevabımı bekle. Cevabımı 10 üzerinden puanla, yanlışsa önce ipucu ver, ikinci denemede de bilemezsem çözümü göster. Sonunda zayıf konularımı listele.
```
**Ne değişti:** Tek seferlik çıktı yerine etkileşimli akış, puanlama ve ipucu kuralı tanımlandı.
