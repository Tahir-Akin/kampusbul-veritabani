create database kampusbul_db;
use kampusbul_db;
 create table kullanicilar (
kullanici_id INT,
ad VARCHAR(50),
soyad VARCHAR(50),
telefon VARCHAR(20),
PRIMARY KEY (kullanici_id)
);

SHOW TABLES;
describe kullanicilar;
select*from kullanicilar;



insert into kullanicilar
(kullanici_id,ad,soyad,telefon)
values
(1,'Örnek','Kullanıcı 1','00000000001'),
(2,'Örnek','Kullanıcı 2','00000000002'),
(3,'Örnek','Kullanıcı 3','00000000003');



create table urunler
(urun_id int,urun_adi varchar(50),renk varchar(50),
primary key (urun_id) 
);

insert into urunler
(urun_id,urun_adi,renk)
values
(1,  'Lenovo IdeaPad 3', 'Siyah'),
(2,  'HP Pavilion 15', 'Gri'),
(3, 'Cuzdan', 'Kahverengi'),
(4, 'Anahtar', 'Gumus');


create table kayitlar (
    kayit_id INT,
    kullanici_id INT,
    urun_id INT,
    tarih DATETIME,
    durum VARCHAR(30),
    PRIMARY KEY (kayit_id),
    FOREIGN KEY (kullanici_id)
	REFERENCES kullanicilar(kullanici_id),
    FOREIGN KEY (urun_id)
	REFERENCES urunler(urun_id)
);
insert into kayitlar
(kayit_id, kullanici_id, urun_id, tarih, durum)
VALUES
(1, 1, 1,  '2026-11-24 10:00:00', 'KAYIP'),
(2, 2, 2,  '2026-11-24 11:00:00', 'BULUNDU'),
(3, 2, 1,  '2026-11-25 09:00:00', 'BULUNDU'),
(4, 3, 3,  '2026-11-25 10:00:00', 'KAYIP'),
(5, 1, 4,  '2026-11-25 11:00:00', 'BULUNDU');


create table  eslestirmeler (
eslestirme_id INT,
kayip_kayit_id INT,
bulunan_kayit_id INT,
tarih DATETIME,
teslim_durumu VARCHAR(30),
primary key (eslestirme_id),
foreign key (kayip_kayit_id)
references kayitlar(kayit_id),
foreign key (bulunan_kayit_id)
references kayitlar(kayit_id)
);
insert into eslestirmeler
(eslestirme_id, kayip_kayit_id, bulunan_kayit_id, tarih, teslim_durumu)
VALUES
(1, 1, 3, '2026-11-25 12:00:00', 'BEKLIYOR');

describe kullanicilar;
describe urunler;
describe kayitlar;
describe eslestirmeler;
  
