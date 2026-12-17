-- Veritabanı dersi SQL alıştırma seti (SQLite). Claude ile üretildi, çalıştırılarak doğrulandı.
CREATE TABLE ogrenci (id INTEGER PRIMARY KEY, ad TEXT NOT NULL);
CREATE TABLE ders (id INTEGER PRIMARY KEY, ad TEXT NOT NULL);
CREATE TABLE kayit (
  ogrenci_id INTEGER NOT NULL REFERENCES ogrenci(id),
  ders_id INTEGER NOT NULL REFERENCES ders(id),
  notu INTEGER,
  PRIMARY KEY (ogrenci_id, ders_id));
INSERT INTO ogrenci VALUES (1,'Ayşe'),(2,'Mehmet'),(3,'Zeynep'),(4,'Ali'),(5,'Elif'),(6,'Can');
INSERT INTO ders VALUES (1,'Veritabanı'),(2,'Python'),(3,'Matematik');
INSERT INTO kayit VALUES (1,1,90),(1,2,80),(2,1,60),(2,3,50),(3,2,95),(3,3,85),(4,1,NULL),(5,2,70);

-- 1) WHERE: Notu 80 ve üzeri kayıtlar, yüksekten düşüğe
SELECT ogrenci_id, ders_id, notu FROM kayit WHERE notu >= 80 ORDER BY notu DESC;

-- 2) INNER JOIN: Veritabanı dersindeki öğrenciler ve notları, ada göre
SELECT o.ad, k.notu FROM kayit k JOIN ogrenci o ON o.id=k.ogrenci_id JOIN ders d ON d.id=k.ders_id
WHERE d.ad='Veritabanı' ORDER BY o.ad;

-- 3) LEFT JOIN: Tüm öğrenciler ve ders sayıları (dersi olmayan 0)
SELECT o.ad, COUNT(k.ders_id) AS ders_sayisi FROM ogrenci o LEFT JOIN kayit k ON k.ogrenci_id=o.id
GROUP BY o.id, o.ad ORDER BY o.id;

-- 4) GROUP BY + HAVING: Ortalaması 75'in üzerindeki dersler
SELECT d.ad, ROUND(AVG(k.notu),2) AS ortalama FROM ders d JOIN kayit k ON k.ders_id=d.id
GROUP BY d.id, d.ad HAVING AVG(k.notu) > 75 ORDER BY ortalama DESC;

-- 5) Alt sorgu: Kendi dersinin ortalamasının üzerinde not alanlar
SELECT o.ad AS ogrenci, d.ad AS ders, k.notu FROM kayit k
JOIN ogrenci o ON o.id=k.ogrenci_id JOIN ders d ON d.id=k.ders_id
WHERE k.notu > (SELECT AVG(k2.notu) FROM kayit k2 WHERE k2.ders_id=k.ders_id)
ORDER BY k.notu DESC;
