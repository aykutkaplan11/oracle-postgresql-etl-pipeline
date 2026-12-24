-- ==========================================
-- 1. KAYNAK VERİTABANI (ORACLE DATABASE 26ai)
-- ==========================================
CREATE TABLE MUSTERILER (
    MUSTERI_ID NUMBER PRIMARY KEY,
    AD_SOYAD VARCHAR2(100),
    SEHIR VARCHAR2(50)
);

INSERT INTO MUSTERILER VALUES (101, 'Ahmet Yılmaz', 'Bursa');
INSERT INTO MUSTERILER VALUES (102, 'Ayşe Kaya', 'İstanbul');
INSERT INTO MUSTERILER VALUES (103, 'Mehmet Demir', 'Ankara');
COMMIT;


-- ==========================================
-- 2. HEDEF VERİTABANI (POSTGRESQL 18)
-- ==========================================
CREATE TABLE satis_ozet_rapor (
    satis_id INT PRIMARY KEY,
    musteri_adi VARCHAR(100),
    sehir VARCHAR(50),
    urun VARCHAR(100),
    kdv_dahil_tutar NUMERIC(10,2)
);
