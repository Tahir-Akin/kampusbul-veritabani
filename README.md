# KampüsBul Veritabanı Projesi

KampüsBul, kampüs içinde kayıp ve bulunan eşyalara ilişkin kayıtların ilişkisel bir veritabanında tutulmasını amaçlayan bir ders projesidir.

## Veritabanı yapısı

- `kullanicilar`: örnek kullanıcı kayıtları
- `urunler`: eşya adı ve rengi
- `kayitlar`: kullanıcı, eşya, tarih ve kayıp/bulundu durumu
- `eslestirmeler`: kayıp ve bulunan kayıtlar arasındaki ilişki ile teslim durumu

Eşleştirme tablosu, önceden belirlenen kayıtlar arasındaki ilişkiyi saklar. Otomatik eşleştirme özelliği bu projede uygulanmamıştır.

## Dosyalar

- `KampubulDB_oluşturma.sql`: veritabanını, tabloları ve örnek kayıtları oluşturur; kontrolleri tüm eklemelerden sonra çalıştırır.
- `kampusbulDB_sorgular.sql`: kayıtları listeleme, filtreleme, JOIN ve gruplama sorgularını içerir.
- `foreign_key_testleri.sql`: geçersiz Foreign Key değerleri için ayrı çalıştırılacak test örneklerini içerir.
- `Kampusbul_erdiyagramı.mwb`: MySQL Workbench ER modelidir.

## Çalıştırma sırası

1. MySQL Workbench'te `KampubulDB_oluşturma.sql` dosyasını temiz bir `kampusbul_db` şeması üzerinde bir kez çalıştırın. Dosya mevcut tabloları silmez; aynı tablolar zaten varsa önce mevcut verilerinizi kontrol edin.
2. Rapor sorguları için `kampusbulDB_sorgular.sql` dosyasını çalıştırın.
3. Foreign Key testlerini ana kurulum dosyasından ayrı olarak kullanın. Hatalı ekleme örneklerini tek tek seçip çalıştırdığınızda `Error Code: 1452` beklenir; test satırları ana SQL dosyasında çalıştırılmaz.
4. ER modelini MySQL Workbench ile açın.

SQL dosyasındaki örnek kullanıcı adları ve telefonlar anonim test değerleridir.

