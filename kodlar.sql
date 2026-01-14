CREATE TABLE Yazarlar(
yazar_id INT PRIMARY KEY,
ad Varchar(25),
soyad Varchar(25),
uyruk Varchar(30),
dogum_yili INT
);

CREATE TABLE Kitaplar(
kitap_id INT PRIMARY KEY,
ISBN Varchar(20),
baslik Varchar(50),
yazar_id INT,
yayinevi Varchar(30),
tur Varchar(30),
basim_yili INT,
stok_adedi INT,
FOREIGN KEY(yazar_id) REFERENCES Yazarlar(yazar_id)
);

CREATE TABLE Uyeler(
uye_id INT PRIMARY KEY,
ad Varchar(25),
soyad Varchar(25),
telefon Varchar(15),
email Varchar(25),
uyelik_tarihi DATE,
ceza_puani INT
);

CREATE TABLE Odunc_Hareketleri(
hareket_id INT PRIMARY KEY,
kitap_id INT,
uye_id INT,
verilis_tarihi DATE,
iade_tarihi DATE,
durum Varchar(20),
FOREIGN KEY (kitap_id) REFERENCES Kitaplar (kitap_id),
FOREIGN KEY(uye_id) REFERENCES Uyeler (uye_id)

);

INSERT INTO Yazarlar (yazar_id, ad, soyad, uyruk, dogum_yili) VALUES
(1,'Orhan','Pamuk','Turkiye',1952),
(2,'Elif','Safak','Turkiye',1971),
(3,'George','Orwell','Ingiltere',1903),
(4,'Fyodor','Dostoyevski','Rusya',1821),
(5,'Paulo','Coelho','Brezilya',1947),
(6,'Victor','Hugo','Fransa',1802),
(7,'Ray','Bradbury','ABD',1920),
(8,'Frank','Herbert','ABD',1920),
(9,'William','Golding','Ingiltere',1911),
(10,'Jack','London','ABD',1876),

(11,'Albert','Camus','Fransa',1913),
(12,'Oguz','Atay','Turkiye',1934),
(13,'Ahmet','Hamdi Tanpinar','Turkiye',1901),
(14,'Halit','Ziya Usakligil','Turkiye',1866),
(15,'Sabahattin','Ali','Turkiye',1907),
(16,'Zulfu','Livaneli','Turkiye',1946),
(17,'Jane','Austen','Ingiltere',1775),
(18,'Charlotte','Bronte','Ingiltere',1816),
(19,'Franz','Kafka','Cekya',1883),
(20,'Khaled','Hosseini','Afganistan',1965),

(21,'Lev','Tolstoy','Rusya',1828),
(22,'Antoine','de Saint-Exupery','Fransa',1900),
(23,'Michael','Ende','Almanya',1929),
(24,'Stefan','Zweig','Avusturya',1881),
(25,'Hakan','Gunday','Turkiye',1976),
(26,'Lev','Tolstoy','Rusya',1828),
(27,'Sun','Tzu','Cin',-544),
(28,'Platon','', 'Yunanistan',-427),
(29,'Ayse','Kulin','Turkiye',1941),
(30,'Zeynep','Gunay','Turkiye',1980),

(31,'Ahmet','Umit','Turkiye',1960),
(32,'Dan','Brown','ABD',1964),
(33,'Stephen','Hawking','Ingiltere',1942),
(34,'Aldous','Huxley','Ingiltere',1894),
(35,'Douglas','Adams','Ingiltere',1952),
(36,'Robert','Jordan','ABD',1948),
(37,'Isaac','Asimov','Rusya/ABD',1920),
(38,'Ayfer','Tunc','Turkiye',1964),
(39,'Nikolay','Gogol','Rusya',1809),
(40,'James','Joyce','İrlanda',1882),

(41,'Stephen','King','ABD',1947),
(42,'J.R.R.','Tolkien','Ingiltere',1892),
(43,'Ursula','Le Guin','ABD',1929),
(44,'Jack','London','ABD',1876),
(45,'Esra','Ezmeci','Turkiye',1986),
(46,'Hector','Garcia','Ispanya',1973),
(47,'James','Clear','ABD',1986),
(48,'Napoleon','Hill','ABD',1883),
(49,'Yuval','Noah Harari','İsrail',1976),
(50,'Mustafa','Kemal Ataturk','Turkiye',1881),

(51,'Yasar','Kemal','Turkiye',1923),
(52,'Oya','Baydar','Turkiye',1940),
(53,'Mary','Shelley','Ingiltere',1797),
(54,'Bram','Stoker','İrlanda',1847),
(55,'Arthur','Conan Doyle','Ingiltere',1859),
(56,'Agatha','Christie','Ingiltere',1890),
(57,'Amin','Maalouf','Lübnan',1949),
(58,'Viktor','Frankl','Avusturya',1905),
(59,'Hermann','Hesse','Almanya',1877),
(60,'Jose','Saramago','Portekiz',1922),

(61,'Gabriel','Garcia Marquez','Kolombiya',1927),
(62,'Milan','Kundera','Cekya',1929),
(63,'Haruki','Murakami','Japonya',1949),
(64,'Margaret','Atwood','Kanada',1939),
(65,'Ernest','Hemingway','ABD',1899),
(66,'John','Steinbeck','ABD',1902),
(67,'George','R.R. Martin','ABD',1948),
(68,'Neil','Gaiman','Ingiltere',1960),
(69,'Umberto','Eco','İtalya',1932),
(70,'Italo','Calvino','İtalya',1923),

(71,'Albert','Einstein','Almanya',1879),
(72,'Carl','Sagan','ABD',1934),
(73,'Richard','Dawkins','Ingiltere',1941),
(74,'Noam','Chomsky','ABD',1928),
(75,'Simone','de Beauvoir','Fransa',1908),
(76,'Jean-Paul','Sartre','Fransa',1905),
(77,'Virginia','Woolf','Ingiltere',1882),
(78,'Oscar','Wilde','İrlanda',1854),
(79,'Charles','Dickens','Ingiltere',1812),
(80,'Mark','Twain','ABD',1835);

INSERT INTO Kitaplar
(kitap_id, ISBN, baslik, yazar_id, yayinevi, tur, basim_yili, stok_adedi)
VALUES
(1,'9780000000011','Masumiyet Muzesi',1,'YKY','Roman',2008,5),
(2,'9780000000012','Kar',1,'YKY','Roman',2002,4),
(3,'9780000000013','Benim Adim Kirmizi',1,'YKY','Tarihi Roman',1998,6),

(4,'9780000000014','Ask',2,'Dogan Kitap','Roman',2009,7),
(5,'9780000000015','Baba ve Pic',2,'Dogan Kitap','Roman',2006,3),

(6,'9780000000016','1984',3,'Can Yayinlari','Distopya',1949,8),
(7,'9780000000017','Hayvan Ciftligi',3,'Can Yayinlari','Distopya',1945,10),

(8,'9780000000018','Suc ve Ceza',4,'Is Bankasi','Klasik',1866,4),
(9,'9780000000019','Karamazov Kardesler',4,'Is Bankasi','Klasik',1880,3),
(10,'9780000000020','Budala',4,'Is Bankasi','Klasik',1869,2),

(11,'9780000000021','Simyaci',5,'Can Yayinlari','Roman',1988,9),
(12,'9780000000022','Veronika Olmek Istiyor',5,'Can Yayinlari','Roman',1998,5),

(13,'9780000000023','Sefiller',6,'Is Bankasi','Klasik',1862,3),
(14,'9780000000024','Notre Damein Kamburu',6,'Is Bankasi','Klasik',1831,4),

(15,'9780000000025','Fahrenheit 451',7,'Ithaki','Bilim Kurgu',1953,6),
(16,'9780000000026','Mars Yilliklari',7,'Ithaki','Bilim Kurgu',1950,4),

(17,'9780000000027','Dune',8,'Ithaki','Bilim Kurgu',1965,5),
(18,'9780000000028','Dune Messiah',8,'Ithaki','Bilim Kurgu',1969,3),

(19,'9780000000029','Sineklerin Tanrisi',9,'Is Bankasi','Roman',1954,6),
(20,'9780000000030','Martin Eden',10,'Is Bankasi','Roman',1909,5),

(21,'9780000000031','Yabanci',11,'Can Yayinlari','Roman',1942,4),
(22,'9780000000032','Veba',11,'Can Yayinlari','Roman',1947,3),

(23,'9780000000033','Tutunamayanlar',12,'Iletisim','Roman',1971,4),
(24,'9780000000034','Tehlikeli Oyunlar',12,'Iletisim','Roman',1973,3),

(25,'9780000000035','Saatleri Ayarlama Enstitusu',13,'Dergah','Roman',1961,5),
(26,'9780000000036','Huzur',13,'Dergah','Roman',1949,4),

(27,'9780000000037','Mai ve Siyah',14,'Is Bankasi','Roman',1897,3),

(28,'9780000000038','Kurk Mantolu Madonna',15,'YKY','Roman',1943,7),
(29,'9780000000039','Icimizdeki Seytan',15,'YKY','Roman',1940,4),

(30,'9780000000040','Serenad',16,'Dogan Kitap','Roman',2011,6),

(31,'9780000000041','Ask ve Gurur',17,'Is Bankasi','Klasik',1813,4),
(32,'9780000000042','Jane Eyre',18,'Is Bankasi','Klasik',1847,5),

(33,'9780000000043','Donusum',19,'Can Yayinlari','Roman',1915,6),
(34,'9780000000044','Dava',19,'Can Yayinlari','Roman',1925,3),

(35,'9780000000045','Ucurtma Avcisi',20,'Everest','Roman',2003,8),
(36,'9780000000046','Bin Muhtesem Gunes',20,'Everest','Roman',2007,6),

(37,'9780000000047','Savas ve Baris',21,'Is Bankasi','Klasik',1869,2),

(38,'9780000000048','Kucuk Prens',22,'Can Yayinlari','Roman',1943,10),

(39,'9780000000049','Momo',23,'Pegasus','Fantastik',1973,6),
(40,'9780000000050','Bitmeyen Oykuler',23,'Pegasus','Fantastik',1979,4),

(41,'9780000000051','Satranc',24,'Is Bankasi','Psikolojik',1942,3),
(42,'9780000000052','Amok Kosucusu',24,'Is Bankasi','Psikolojik',1922,5),

(43,'9780000000053','Kinyas ve Kayra',25,'April','Roman',2000,4),

(44,'9780000000054','Dirilis',26,'Is Bankasi','Klasik',1899,3),

(45,'9780000000055','Savas Sanati',27,'Is Bankasi','Felsefe',-500,6),
(46,'9780000000056','Devlet',28,'Is Bankasi','Felsefe',-380,4),

(47,'9780000000057','Cam Sato',30,'YKY','Roman',2020,3),
(48,'9780000000058','Kor Saatler',30,'YKY','Roman',2017,4),

(49,'9780000000059','Sis ve Gece',31,'Dogan Kitap','Polisiye',1996,5),
(50,'9780000000060','Beyoglu Rapsodisi',31,'Dogan Kitap','Polisiye',2003,3);

INSERT INTO Kitaplar
(kitap_id, ISBN, baslik, yazar_id, yayinevi, tur, basim_yili, stok_adedi)
VALUES
(51,'9780000000061','Inferno',32,'Altin Kitaplar','Gerilim',2013,6),
(52,'9780000000062','Da Vinci Sifresi',32,'Altin Kitaplar','Gerilim',2003,8),
(53,'9780000000063','Melekler ve Seytanlar',32,'Altin Kitaplar','Gerilim',2000,5),

(54,'9780000000064','Zamanin Kisa Tarihi',33,'Alfa','Bilim',1988,4),
(55,'9780000000065','Kara Delikler',33,'Alfa','Bilim',2018,3),

(56,'9780000000066','Cesur Yeni Dunya',34,'Is Bankasi','Distopya',1932,7),

(57,'9780000000067','Otostopcunun Galaksi Rehberi',35,'Alfa','Bilim Kurgu',1979,9),

(58,'9780000000068','Zaman Carki',36,'Ithaki','Bilim Kurgu',1990,4),

(59,'9780000000069','Ben Robot',37,'Ithaki','Bilim Kurgu',1950,6),

(60,'9780000000070','Sah Mat',38,'Kirmizi Kedi','Roman',2015,3),

(61,'9780000000071','Bir Delinin Hatira Defteri',39,'Is Bankasi','Klasik',1835,4),
(62,'9780000000072','Palto',39,'Is Bankasi','Klasik',1842,6),

(63,'9780000000073','Ulysses',40,'YKY','Modern',1922,2),

(64,'9780000000074','Hayvan Mezarligi',41,'Altin Kitaplar','Korku',1983,5),
(65,'9780000000075','O',41,'Altin Kitaplar','Korku',1986,4),

(66,'9780000000076','Silmarillion',42,'Metis','Fantastik',1977,6),
(67,'9780000000077','Hobbit',42,'Metis','Fantastik',1937,8),

(68,'9780000000078','Yerdeniz',43,'Metis','Fantastik',1968,5),

(69,'9780000000079','Cesaretin Cagrisi',44,'Is Bankasi','Roman',1903,4),

(70,'9780000000080','Simdi ve Burada',45,'Destek','Kisisel Gelisim',2019,7),

(71,'9780000000081','Ikigai',46,'Pegasus','Kisisel Gelisim',2016,6),

(72,'9780000000082','Atomik Aliskanliklar',47,'Pegasus','Kisisel Gelisim',2018,9),

(73,'9780000000083','Dusun ve Zengin Ol',48,'Koridor','Kisisel Gelisim',1937,5),

(74,'9780000000084','Sapiens',49,'Kolektif','Tarih',2011,8),
(75,'9780000000085','Homo Deus',49,'Kolektif','Tarih',2015,6),
(76,'9780000000086','21 Lessons for 21st Century',49,'Kolektif','Tarih',2018,4),

(77,'9780000000087','Nutuk',50,'Is Bankasi','Tarih',1927,5),

(78,'9780000000088','Ince Memed',51,'YKY','Roman',1955,7),
(79,'9780000000089','Yer Demir Gok Bakir',51,'YKY','Roman',1963,4),
(80,'9780000000090','Olmez Otu',51,'YKY','Roman',1968,3),

(81,'9780000000091','Frankenstein',53,'Is Bankasi','Korku',1818,5),

(82,'9780000000092','Dracula',54,'Is Bankasi','Korku',1897,4),

(83,'9780000000093','Sherlock Holmes',55,'Is Bankasi','Polisiye',1892,7),

(84,'9780000000094','Cinayet Alfabesi',56,'Altin Kitaplar','Polisiye',1936,3),

(85,'9780000000095','Dogunun Limanlari',57,'Everest','Roman',2010,4),

(86,'9780000000096','Hayatin Anlami',58,'Say','Felsefe',2004,6),

(87,'9780000000097','Bozkirkurdu',59,'Is Bankasi','Roman',1927,5),

(88,'9780000000098','Korluk',60,'Kirmizi Kedi','Roman',1995,4),

(89,'9780000000099','Yuz Yillik Yalnizlik',61,'Can Yayinlari','Roman',1967,6),

(90,'9780000000100','Varolmanin Dayanilmaz Hafifligi',62,'Can Yayinlari','Roman',1984,3),

(91,'9780000000101','Norvec Ormani',63,'Dogan Kitap','Roman',1987,5),

(92,'9780000000102','Damizlik Kizin Oykusu',64,'Ithaki','Distopya',1985,4),

(93,'9780000000103','Catin Altinda',65,'Is Bankasi','Roman',1929,3),

(94,'9780000000104','Gazap Uzumleri',66,'Is Bankasi','Roman',1939,6),

(95,'9780000000105','Taht Oyunlari',67,'Epsilon','Fantastik',1996,8),

(96,'9780000000106','Amerikan Tanrilari',68,'Pegasus','Fantastik',2001,5),

(97,'9780000000107','Gulun Adi',69,'Can Yayinlari','Tarihi Roman',1980,4),

(98,'9780000000108','Gorunmez Kentler',70,'YKY','Modern',1972,3),

(99,'9780000000109','Dunya Nasil Var Oldu',72,'Alfa','Bilim',1980,6),

(100,'9780000000110','Oliver Twist',79,'Is Bankasi','Klasik',1838,5);

INSERT INTO Uyeler
(uye_id, ad, soyad, telefon, email, uyelik_tarihi, ceza_puani)
VALUES
(1,'Ayse','Yilmaz','05321234567','ayse.yilmaz@gmail.com','2022-01-15',0),
(2,'Mehmet','Kaya','05439876543','mehmet.kaya@gmail.com','2021-11-20',2),
(3,'Elif','Demir','05551239876','elif.demir@gmail.com','2023-03-10',0),
(4,'Ahmet','Can','05072345678','ahmet.can@gmail.com','2020-06-05',5),
(5,'Zeynep','Aydin','05367891234','zeynep.aydin@gmail.com','2022-09-18',1),
(6,'Mert','Sahin','05461239845','mert.sahin@gmail.com','2021-02-14',0),
(7,'Buse','Kilic','05569871234','buse.kilic@gmail.com','2023-01-09',0),
(8,'Emre','Arslan','05083456712','emre.arslan@gmail.com','2019-12-22',7),
(9,'Ceren','Yildiz','05324567891','ceren.yildiz@gmail.com','2022-04-30',0),
(10,'Onur','Polat','05498761234','onur.polat@gmail.com','2020-10-11',3),

(11,'Derya','Koc','05553467812','derya.koc@gmail.com','2021-07-19',0),
(12,'Burak','Eren','05099871234','burak.eren@gmail.com','2023-05-02',0),
(13,'Selin','Ozturk','05345678901','selin.ozturk@gmail.com','2022-08-14',1),
(14,'Kerem','Bozkurt','05461234598','kerem.bozkurt@gmail.com','2019-03-27',6),
(15,'Naz','Celik','05559871230','naz.celik@gmail.com','2021-12-01',0),

(16,'Hakan','Yavuz','05072349876','hakan.yavuz@gmail.com','2020-04-16',2),
(17,'Melis','Tas','05331239876','melis.tas@gmail.com','2023-02-21',0),
(18,'Okan','Ucar','05469871245','okan.ucar@gmail.com','2021-09-09',4),
(19,'Irem','Kurt','05552349871','irem.kurt@gmail.com','2022-06-06',0),
(20,'Furkan','Aksoy','05083456129','furkan.aksoy@gmail.com','2020-01-30',8),

(21,'Ece','Sari','05364598712','ece.sari@gmail.com','2023-04-17',0),
(22,'Batuhan','Gunes','05431239871','batuhan.gunes@gmail.com','2021-05-25',1),
(23,'Asli','Bulut','05563498721','asli.bulut@gmail.com','2022-10-08',0),
(24,'Yigit','Karaca','05098712364','yigit.karaca@gmail.com','2019-08-13',9),
(25,'Damla','Ozer','05323498765','damla.ozer@gmail.com','2020-11-29',2),

(26,'Baris','Tekin','05439871236','baris.tekin@gmail.com','2021-06-01',0),
(27,'Seda','Kaplan','05567892341','seda.kaplan@gmail.com','2022-02-18',0),
(28,'Kaan','Simsek','05061239874','kaan.simsek@gmail.com','2023-07-03',0),
(29,'Pinar','Dogru','05349871236','pinar.dogru@gmail.com','2021-04-10',3),
(30,'Tolga','Erdem','05472369814','tolga.erdem@gmail.com','2019-01-05',6),

(31,'Gizem','Cinar','05563478912','gizem.cinar@gmail.com','2022-12-12',0),
(32,'Serhat','Acar','05093478126','serhat.acar@gmail.com','2020-09-21',4),
(33,'Nisa','Alkan','05367812459','nisa.alkan@gmail.com','2023-06-15',0),
(34,'Umut','Dogan','05461238974','umut.dogan@gmail.com','2021-03-03',1),
(35,'Leyla','Sezer','05572348961','leyla.sezer@gmail.com','2019-10-28',7),

(36,'Kubilay','Korkmaz','05062349871','kubilay.korkmaz@gmail.com','2020-05-07',2),
(37,'Beyza','Ergin','05393478125','beyza.ergin@gmail.com','2022-07-19',0),
(38,'Ali','Cetin','05438971245','ali.cetin@gmail.com','2021-01-11',5),
(39,'Hande','Yuce','05561239874','hande.yuce@gmail.com','2023-08-01',0),
(40,'Sinan','Toprak','05073498126','sinan.toprak@gmail.com','2019-02-14',8);

INSERT INTO Odunc_Hareketleri
(hareket_id, kitap_id, uye_id, verilis_tarihi, iade_tarihi, durum)
VALUES
(1,12,3,'2024-01-05','2024-01-20','Iade Edildi'),
(2,5,7,'2024-01-10','2024-02-01','Gecikmis'),
(3,33,12,'2024-01-15','2024-01-25','Iade Edildi'),
(4,78,4,'2024-01-18',NULL,'Aktif'),
(5,44,9,'2024-01-20','2024-02-10','Gecikmis'),

(6,19,15,'2024-02-01','2024-02-14','Iade Edildi'),
(7,87,22,'2024-02-03',NULL,'Aktif'),
(8,61,18,'2024-02-05','2024-02-20','Gecikmis'),
(9,10,6,'2024-02-07','2024-02-15','Iade Edildi'),
(10,55,11,'2024-02-09',NULL,'Aktif'),

(11,29,20,'2024-02-11','2024-02-25','Gecikmis'),
(12,70,14,'2024-02-13','2024-02-22','Iade Edildi'),
(13,91,27,'2024-02-15',NULL,'Aktif'),
(14,8,2,'2024-02-17','2024-02-28','Gecikmis'),
(15,64,30,'2024-02-19','2024-02-27','Iade Edildi'),

(16,46,16,'2024-03-01','2024-03-18','Gecikmis'),
(17,3,5,'2024-03-03','2024-03-12','Iade Edildi'),
(18,52,8,'2024-03-05',NULL,'Aktif'),
(19,99,35,'2024-03-07','2024-03-22','Gecikmis'),
(20,14,21,'2024-03-09','2024-03-19','Iade Edildi'),

(21,73,26,'2024-03-11',NULL,'Aktif'),
(22,31,10,'2024-03-13','2024-03-25','Gecikmis'),
(23,67,19,'2024-03-15','2024-03-23','Iade Edildi'),
(24,6,1,'2024-03-17',NULL,'Aktif'),
(25,85,33,'2024-03-19','2024-04-05','Gecikmis'),

(26,58,28,'2024-04-01','2024-04-10','Iade Edildi'),
(27,90,24,'2024-04-03',NULL,'Aktif'),
(28,21,17,'2024-04-05','2024-04-20','Gecikmis'),
(29,49,31,'2024-04-07','2024-04-16','Iade Edildi'),
(30,72,13,'2024-04-09',NULL,'Aktif'),

(31,16,36,'2024-04-11','2024-04-28','Gecikmis'),
(32,94,29,'2024-04-13','2024-04-22','Iade Edildi'),
(33,40,25,'2024-04-15',NULL,'Aktif'),
(34,7,32,'2024-04-17','2024-05-03','Gecikmis'),
(35,60,34,'2024-04-19','2024-04-27','Iade Edildi'),

(36,2,23,'2024-05-01',NULL,'Aktif'),
(37,83,37,'2024-05-03','2024-05-18','Gecikmis'),
(38,26,39,'2024-05-05','2024-05-15','Iade Edildi'),
(39,68,40,'2024-05-07',NULL,'Aktif'),
(40,11,4,'2024-05-09','2024-05-25','Gecikmis'),

(41,97,6,'2024-05-11','2024-05-20','Iade Edildi'),
(42,35,15,'2024-05-13',NULL,'Aktif'),
(43,76,9,'2024-05-15','2024-05-30','Gecikmis'),
(44,18,12,'2024-05-17','2024-05-26','Iade Edildi'),
(45,54,27,'2024-05-19',NULL,'Aktif'),

(46,63,20,'2024-06-01','2024-06-18','Gecikmis'),
(47,28,7,'2024-06-03','2024-06-12','Iade Edildi'),
(48,80,14,'2024-06-05',NULL,'Aktif'),
(49,41,22,'2024-06-07','2024-06-25','Gecikmis'),
(50,92,18,'2024-06-09','2024-06-20','Iade Edildi'),

(51,34,1,'2024-06-11',NULL,'Aktif'),
(52,66,11,'2024-06-13','2024-06-28','Gecikmis'),
(53,15,5,'2024-06-15','2024-06-24','Iade Edildi'),
(54,89,30,'2024-06-17',NULL,'Aktif'),
(55,23,8,'2024-06-19','2024-07-05','Gecikmis'),

(56,71,16,'2024-07-01','2024-07-10','Iade Edildi'),
(57,4,19,'2024-07-03',NULL,'Aktif'),
(58,96,26,'2024-07-05','2024-07-20','Gecikmis'),
(59,38,33,'2024-07-07','2024-07-16','Iade Edildi'),
(60,50,10,'2024-07-09',NULL,'Aktif');
