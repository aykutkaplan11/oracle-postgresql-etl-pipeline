# Oracle 26ai & CSV to PostgreSQL 18 ETL Pipeline (Apache Hop)

Bu proje, farklı veri kaynaklarından (İlişkisel Veritabanı ve Düz Dosya) gelen ham verilerin **Apache Hop** kullanılarak birleştirilmesi, temizlenmesi, dönüştürülmesi ve hedef veri ambarına (**PostgreSQL**) yüklenmesi sürecini (ETL) uçtan uca göstermektedir.

## 🏗️ Mimari ve Akış Adımları

![ETL Akış Görseli](akis_goruntusu.png)

1. **Extract (Veri Çıkarma):**
   * **Oracle Database 26ai (`Table input`):** Ana müşteri verileri (`MUSTERILER` tablosu) JDBC üzerinden okunur.
   * **CSV Dosyası (`CSV file input`):** Günlük satış hareketleri (`satislar.csv`) dosya sisteminden okunur.
2. **Transform (Veri Birleştirme ve Dönüştürme):**
   * **Veri Zenginleştirme (`Stream lookup`):** Satış kayıtları ile Oracle'daki müşteri bilgileri `MUSTERI_ID` anahtarı üzerinden eşleştirilir (`JOIN`).
   * **Veri Temizleme (`Replace in string`):** Karakter kodlama (encoding) kaynaklı bozuk Türkçe karakterler standart UTF-8 formatına dönüştürülür.
   * **İş Kuralı / Hesaplama (`JavaScript`):** Birim satış tutarları üzerinden `%20 KDV` hesaplanarak `kdv_dahil_tutar` alanı türetilir.
3. **Load (Veri Yükleme):**
   * **PostgreSQL 18 (`Table output`):** İşlenen ve doğrulanan veriler hedef veritabanındaki `satis_ozet_rapor` tablosuna aktarılır.

## 🛠️ Kullanılan Teknolojiler
* **ETL Aracı:** Apache Hop 2.20.0 (Java JDK 21)
* **Kaynak Veritabanı:** Oracle AI Database 26ai Free
* **Hedef Veritabanı:** PostgreSQL 18
* **Diller:** SQL, PL/SQL, JavaScript
