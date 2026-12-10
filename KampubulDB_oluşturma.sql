-- ==========================================
-- KAMPUSBUL - VERITABANI OLUSTURMA
-- ==========================================

CREATE DATABASE IF NOT EXISTS kampusbul_db
    DEFAULT CHARACTER SET utf8mb4;

USE kampusbul_db;

-- 1. KULLANICILAR
CREATE TABLE kullanicilar (
    kullanici_id INT NOT NULL,
    ad VARCHAR(50),
    soyad VARCHAR(50),
    telefon VARCHAR(20),
    PRIMARY KEY (kullanici_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO kullanicilar (kullanici_id, ad, soyad, telefon)
VALUES
    (1, 'Ornek', 'Kullanici 1', '00000000001'),
    (2, 'Ornek', 'Kullanici 2', '00000000002'),
    (3, 'Ornek', 'Kullanici 3', '00000000003');

-- 2. URUNLER
CREATE TABLE urunler (
    urun_id INT NOT NULL,
    urun_adi VARCHAR(50),
    renk VARCHAR(50),
    PRIMARY KEY (urun_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO urunler (urun_id, urun_adi, renk)
VALUES
    (1, 'Lenovo IdeaPad 3', 'Siyah'),
    (2, 'HP Pavilion 15', 'Gri'),
    (3, 'Cüzdan', 'Kahverengi'),
    (4, 'Anahtar', 'Gümüş');

-- 3. KAYITLAR
CREATE TABLE kayitlar (
    kayit_id INT NOT NULL,
    kullanici_id INT,
    urun_id INT,
    tarih DATETIME,
    durum VARCHAR(30),
    PRIMARY KEY (kayit_id),
    FOREIGN KEY (kullanici_id)
        REFERENCES kullanicilar(kullanici_id),
    FOREIGN KEY (urun_id)
        REFERENCES urunler(urun_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO kayitlar (kayit_id, kullanici_id, urun_id, tarih, durum)
VALUES
    (1, 1, 1, '2026-11-24 10:00:00', 'KAYIP'),
    (2, 2, 2, '2026-11-24 11:00:00', 'BULUNDU'),
    (3, 2, 1, '2026-11-25 09:00:00', 'BULUNDU'),
    (4, 3, 3, '2026-11-25 10:00:00', 'KAYIP'),
    (5, 1, 4, '2026-11-25 11:00:00', 'BULUNDU');

-- 4. ESLESTIRMELER
CREATE TABLE eslestirmeler (
    eslestirme_id INT NOT NULL,
    kayip_kayit_id INT,
    bulunan_kayit_id INT,
    tarih DATETIME,
    teslim_durumu VARCHAR(30),
    PRIMARY KEY (eslestirme_id),
    FOREIGN KEY (kayip_kayit_id)
        REFERENCES kayitlar(kayit_id),
    FOREIGN KEY (bulunan_kayit_id)
        REFERENCES kayitlar(kayit_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO eslestirmeler
    (eslestirme_id, kayip_kayit_id, bulunan_kayit_id, tarih, teslim_durumu)
VALUES
    (1, 1, 3, '2026-11-25 12:00:00', 'BEKLIYOR');

-- Kontroller: tablo ve sütun bilgileri, örnek kullanıcı satırları
SHOW TABLES;
DESCRIBE kullanicilar;
DESCRIBE urunler;
DESCRIBE kayitlar;
DESCRIBE eslestirmeler;
SELECT * FROM kullanicilar;

-- Beklenen örnek kayıt sayıları: 3 kullanıcı, 4 ürün, 5 kayıt, 1 eşleştirme
SELECT 'kullanicilar' AS tablo, COUNT(*) AS kayit_sayisi FROM kullanicilar
UNION ALL
SELECT 'urunler', COUNT(*) FROM urunler
UNION ALL
SELECT 'kayitlar', COUNT(*) FROM kayitlar
UNION ALL
SELECT 'eslestirmeler', COUNT(*) FROM eslestirmeler;

