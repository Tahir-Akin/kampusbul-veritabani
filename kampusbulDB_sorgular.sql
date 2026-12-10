-- ==========================================
-- KAMPUSBUL - SQL SORGULARI
-- ==========================================

USE kampusbul_db;

-- 1. TÜM KAYITLARI LİSTELE
SELECT
    kayit.kayit_id,
    kullanici.ad,
    kullanici.soyad,
    urun.urun_adi,
    urun.renk,
    kayit.tarih,
    kayit.durum
FROM kayitlar AS kayit
INNER JOIN kullanicilar AS kullanici
    ON kayit.kullanici_id = kullanici.kullanici_id
INNER JOIN urunler AS urun
    ON kayit.urun_id = urun.urun_id;

-- 2. KAYIP EŞYALARI LİSTELE
SELECT
    kayit.kayit_id,
    kullanici.ad,
    kullanici.soyad,
    urun.urun_adi,
    urun.renk,
    kayit.tarih
FROM kayitlar AS kayit
INNER JOIN kullanicilar AS kullanici
    ON kayit.kullanici_id = kullanici.kullanici_id
INNER JOIN urunler AS urun
    ON kayit.urun_id = urun.urun_id
WHERE kayit.durum = 'KAYIP';

-- 3. BULUNAN EŞYALARI LİSTELE
SELECT
    kayit.kayit_id,
    kullanici.ad,
    kullanici.soyad,
    urun.urun_adi,
    urun.renk,
    kayit.tarih
FROM kayitlar AS kayit
INNER JOIN kullanicilar AS kullanici
    ON kayit.kullanici_id = kullanici.kullanici_id
INNER JOIN urunler AS urun
    ON kayit.urun_id = urun.urun_id
WHERE kayit.durum = 'BULUNDU';

-- 4. KAYITLI EŞLEŞTİRMELERİ LİSTELE
-- Bu sorgu eşleştirmeler tablosundaki kayıtları gösterir; otomatik eşleştirme yapmaz.
SELECT
    eslestirme.eslestirme_id,
    kayip_kullanici.ad AS kaybeden_kisi,
    kayip_urun.urun_adi AS kayip_urun,
    bulan_kullanici.ad AS bulan_kisi,
    bulunan_urun.urun_adi AS bulunan_urun,
    eslestirme.teslim_durumu
FROM eslestirmeler AS eslestirme
INNER JOIN kayitlar AS kayip_kayit
    ON eslestirme.kayip_kayit_id = kayip_kayit.kayit_id
INNER JOIN kullanicilar AS kayip_kullanici
    ON kayip_kayit.kullanici_id = kayip_kullanici.kullanici_id
INNER JOIN urunler AS kayip_urun
    ON kayip_kayit.urun_id = kayip_urun.urun_id
INNER JOIN kayitlar AS bulunan_kayit
    ON eslestirme.bulunan_kayit_id = bulunan_kayit.kayit_id
INNER JOIN kullanicilar AS bulan_kullanici
    ON bulunan_kayit.kullanici_id = bulan_kullanici.kullanici_id
INNER JOIN urunler AS bulunan_urun
    ON bulunan_kayit.urun_id = bulunan_urun.urun_id;

-- 5. KULLANICILARIN İLAN SAYILARI
SELECT
    kullanici.kullanici_id,
    kullanici.ad,
    kullanici.soyad,
    COUNT(kayit.kayit_id) AS ilan_sayisi
FROM kullanicilar AS kullanici
LEFT JOIN kayitlar AS kayit
    ON kullanici.kullanici_id = kayit.kullanici_id
GROUP BY
    kullanici.kullanici_id,
    kullanici.ad,
    kullanici.soyad;

-- 6. KAYIP VE BULUNAN EŞYA İSTATİSTİĞİ
SELECT
    durum,
    COUNT(*) AS toplam
FROM kayitlar
GROUP BY durum;

-- 7. TABLOLARIN KAYIT SAYILARI
SELECT 'kullanicilar' AS tablo, COUNT(*) AS kayit_sayisi
FROM kullanicilar
UNION ALL
SELECT 'urunler', COUNT(*) FROM urunler
UNION ALL
SELECT 'kayitlar', COUNT(*) FROM kayitlar
UNION ALL
SELECT 'eslestirmeler', COUNT(*) FROM eslestirmeler;

