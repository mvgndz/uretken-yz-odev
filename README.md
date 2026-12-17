# Üretken Yapay Zekâ ile Problem Çözme
**Konu:** Yapay zekâ ile kişiselleştirilmiş ders çalışma planı hazırlama (Veritabanı dersi)

## Problem
Veritabanı finaline 14 günü ve günde 90 dakikası olan, SQL'de başlangıç seviyesinde bir öğrenci nereden başlayacağını, neye ne kadar zaman ayıracağını ve öğrenip öğrenmediğini nasıl ölçeceğini bilmiyor. Genel internet planları bu koşullara uymuyor.

## Amaç
Üretken yapay zekâ ile (1) günlük, ölçülebilir bir çalışma planı ve (2) doğruluğu test edilmiş bir SQL alıştırma seti üretmek.

## Yöntem
1. Basit promptla ilk cevabı almak
2. Promptu Rol + Bağlam + Görev + Kısıt + Biçim ile iyileştirmek
3. İki cevabı karşılaştırmak
4. Aynı promptu ikinci bir araçta denemek
5. SQL çıktılarını SQLite'ta çalıştırarak doğrulamak

## Araçlar
Claude, Google Gemini, SQLite + Python (doğrulama)

## Dosyalar
| Dosya | İçerik |
|---|---|
| [promptlar.md](promptlar.md) | 5 ilk + 5 iyileştirilmiş prompt |
| [karsilastirma.md](karsilastirma.md) | Prompt ve araç karşılaştırması, doğruluk kontrolü |
| [sonuc.md](sonuc.md) | Değerlendirme |
| [ekran-goruntuleri/](ekran-goruntuleri/) | Süreç ekran görüntüleri |
| [ciktilar/calisma-plani.md](ciktilar/calisma-plani.md) | **Nihai ürün:** 14 günlük plan |
| [ciktilar/sql-alistirmalari.sql](ciktilar/sql-alistirmalari.sql) | **Nihai ürün:** 5 soruluk SQL seti |

## Doğrulamayı çalıştırma
```bash
python ciktilar/dogrula.py
```
