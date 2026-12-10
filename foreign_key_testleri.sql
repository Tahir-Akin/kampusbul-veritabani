-- ==========================================
-- FOREIGN KEY TESTLERI
-- ==========================================
-- Kurulum dosyası çalıştırıldıktan sonra kullanın.
-- Her INSERT bilinçli olarak geçersiz bir ID içerir.
-- Her satırı tek tek seçip çalıştırın; Error Code: 1452 beklenen sonuçtur.
-- Bu testleri ana kurulum dosyasına eklemeyin.

USE kampusbul_db;

-- Test 1: Olmayan kullanıcı ID'si (kayitlar.kullanici_id)
-- INSERT INTO kayitlar (kayit_id, kullanici_id, urun_id, tarih, durum)
-- VALUES (99, 999, 1, NOW(), 'KAYIP');

-- Test 2: Olmayan ürün ID'si (kayitlar.urun_id)
-- INSERT INTO kayitlar (kayit_id, kullanici_id, urun_id, tarih, durum)
-- VALUES (99, 1, 999, NOW(), 'KAYIP');

-- Test 3: Olmayan kayıp kayıt ID'si (eslestirmeler.kayip_kayit_id)
-- INSERT INTO eslestirmeler
--     (eslestirme_id, kayip_kayit_id, bulunan_kayit_id, tarih, teslim_durumu)
-- VALUES (99, 999, 3, NOW(), 'BEKLIYOR');

-- Test 4: Olmayan bulunan kayıt ID'si (eslestirmeler.bulunan_kayit_id)
-- INSERT INTO eslestirmeler
--     (eslestirme_id, kayip_kayit_id, bulunan_kayit_id, tarih, teslim_durumu)
-- VALUES (99, 1, 999, NOW(), 'BEKLIYOR');

-- Hatalı INSERT denemeleri tabloya eklenmemelidir.
SELECT COUNT(*) AS kayit_sayisi FROM kayitlar;
SELECT COUNT(*) AS eslestirme_sayisi FROM eslestirmeler;

