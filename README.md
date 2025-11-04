# 🛒 E-Ticaret Veritabanı Çözümü (SQL DDL/DML & Raporlama)

Bu depo, modern bir E-Ticaret platformunun temel işleyişini yönetmek üzere tasarlanmış, ilişkisel veritabanı yönetim sistemleri (RDBMS) prensiplerine uygun bir SQL projesidir. Proje, veri bütünlüğünü korumaya ve analitik raporlama ihtiyaçlarına cevap vermeye odaklanmıştır.

## ⚙️ Proje Teknolojileri

* **Veritabanı Sistemi:** SQL (MS SQL Server veya uyumlu herhangi bir RDBMS)
* **Odak Alanı:** Veri Modelleme (DDL), Veri Bütünlüğü (Kısıtlamalar) ve Gelişmiş Raporlama (JOIN, GROUP BY, Alt Sorgular).

---

## 🏗️ Veritabanı Şeması ve Tasarım Kararları

Şema, veri tekrarını önlemek ve tutarlılığı artırmak amacıyla **Normalizasyon (3NF)** kurallarına uygun olarak tasarlanmıştır.

### 1. Temel Yapı ve İlişkiler

| Tablo | Amaç | Kritik İlişki |
| :--- | :--- | :--- |
| `Musteri` | Müşteri temel bilgileri. | `kayit_tarihi` otomatik olarak atanır. |
| `Satici` | Ürünleri sağlayan satıcı bilgileri. | |
| `Kategori` | Ürün kategorileri. | |
| `Urun` | Ürün detayları. | `kategori_id` ve `satici_id` ile `FOREIGN KEY` bağlantısı. |
| `Siparis` | Siparişin genel bilgileri. | `musteri_id` ile `FOREIGN KEY` bağlantısı. |
| `Siparis_Detay` | Hangi siparişte, hangi üründen, kaç adet ve kaç liraya satıldığını tutar. | `siparis_id` ve `urun_id` ile **Bileşik Anahtar** (mantıksal olarak). |

### 2. Kritik Veri Bütünlüğü ve Kısıtlamalar

* **Otomatik Artan Anahtarlar:** Tüm ana tablolarda `IDENTITY(1,1)` kullanılarak benzersiz ve otomatik artan birincil anahtarlar sağlanmıştır.
* **Benzersizlik (UNIQUE):** `Musteri.email` alanı benzersizdir.
* **Değer Kontrolü (CHECK):** `Urun.fiyat`, `Urun.stok`, `Siparis_Detay.adet` ve `Siparis_Detay.fiyat` alanlarında negatif değer girişi engellenmiştir (`CHECK (fiyat >= 0)`).

---

## 📊 Örnek Raporlama ve Analitik Sorgular

Proje, iş zekası (BI) ihtiyaçlarını karşılamak üzere çeşitli JOIN ve GROUP BY sorguları ile test edilmiştir:

1.  **Coğrafi Dağılım:** Şehir bazında müşteri sayısı (`GROUP BY`).
2.  **Sektör Performansı:** Kategori bazında toplam satış geliri (`JOIN` ve `SUM`).
3.  **Tarihsel Analiz:** Aylık sipariş sayısı (`GROUP BY MONTH()`).
4.  **En İyi/Kötü Performans:** En çok kazandıran ilk 3 kategori (`TOP 3` ve `ORDER BY`).
5.  **Kayıp Analizi:** Hiç sipariş vermemiş müşterileri (`LEFT JOIN IS NULL`) ve hiç satılmamış ürünleri listeleme.
6.  **Pazar Bölümleme:** Belirli bir kategorideki ürünü satın almış müşterileri listeleme (`Subquery`/`DISTINCT`).

Bu yapı, veritabanının sadece veri depolamakla kalmayıp, iş kararlarına destek olacak analizler üretebildiğini göstermektedir.