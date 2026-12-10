# KampüsBul Veritabanı Projesi

KampüsBul, kampüs içinde kayıp ve bulunan eşyalara ilişkin kayıtların ilişkisel bir veritabanında tutulmasını amaçlayan bir ders projesidir.

## Veritabanı kapsamı

- `kullanicilar`: örnek kullanıcı kayıtları
- `urunler`: eşya adı ve rengi
- `kayitlar`: kullanıcı, eşya, tarih ve kayıp/bulundu durumu
- `eslestirmeler`: kayıp ve bulunan kayıtlar arasındaki ilişki ile teslim durumu

Eşleştirme tablosu, kayıtlar arasındaki ilişkiyi saklar. Otomatik eşleştirme özelliği bu projede uygulanmamıştır.

## Dosyalar

- `KampubulDB_oluşturma.sql`: veritabanı, tablolar ve örnek kayıtlar
- `kampusbulDB_sorgular.sql`: JOIN, filtreleme ve gruplama sorguları
- `Kampusbul_erdiyagramı.mwb`: MySQL Workbench ER modeli

## Çalıştırma

MySQL Workbench'te önce `KampubulDB_oluşturma.sql`, ardından `kampusbulDB_sorgular.sql` dosyasını çalıştırın. ER modelini MySQL Workbench ile açabilirsiniz.

SQL dosyasındaki örnek kullanıcı adları ve telefonlar, depoda paylaşım için anonim test değerleriyle değiştirilmiştir.
