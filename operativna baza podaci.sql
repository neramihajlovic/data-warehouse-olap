INSERT INTO MESTO (IdMes, Mesto) VALUES
(1,'Jagodina'),
(2,'Beograd'),
(3,'Novi Sad'),
(4,'Kragujevac'),
(5,'Subotica'),
(6,'Čačak'),
(7,'Pančevo'),
(8,'Niš'),
(9,'Leskovac'),
(10,'Užice');


INSERT INTO KORISNIK(IdKor, Ime, Prezime, Mobilni, Email, Godiste, Pol, IdM) VALUES
(1,'Nera','Mihajlovic','060111111','nera@gmail.com',2003,'Ž',1),
(2,'Savo','Ivanovic','060222222','savo@gmail.com',2005,'M',2),
(3,'Darija','Mihajlovic','060333333','darija@gmail.com',2010,'Ž',3),
(4,'Ilija','Nikolić','060444444','ilija@gmail.com',1997,'M',4),
(5,'Anastasija','Novakovic','060555555','anjica@gmail.com',2003,'Ž',5),
(6,'Luka','Stojanovicc','060666666','luka@gmail.com',2002,'M',6),
(7,'Minja','Krstic','060777777','minja@gmail.com',1995,'Ž',7),
(8,'Nemanja','Stosic','060888888','nemanja@gmail.com',1996,'M',8),
(9,'Sanja','Stanković','060999999','sanja@gmail.com',1977,'Ž',9),
(10,'Predrag','Perkovic','060101010','pedja@gmail.com',1973,'M',10);


INSERT INTO KATEGORIJA(IdKat, Naziv) VALUES
(1,'Hrana'),
(2,'Odeća'),
(3,'Obuća'),
(4,'Knjige'),
(5,'Sport'),
(6,'Nameštaj'),
(7,'Igračke'),
(8,'Tehnika'),
(9,'Kozmetika'),
(10,'Umetnost');

INSERT INTO ARTIKAL(IdArt, Naziv, Opis, Cena, Popust, Kolicina, IdKor, IdKat)
VALUES
(1,'Čokolada','Milka lesnik',200,0,100,1,1),
(2,'Jakna','Zimska jakna',7500,10,20,2,2),
(3,'Patike','Sportske patike za trčanje',9500,5,15,3,3),
(4,'Roman','Ljubavni roman',1200,0,40,4,4),
(5,'Tegovi','Set tegova 20kg',6000,0,10,5,5),
(6,'Sto','Drveni trpezarijski sto',18000,7,5,6,6),
(7,'Lutka','Barbie lutka',2200,0,25,7,7),
(8,'Laptop','Lenovo',55000,8,12,8,8),
(9,'Šampon','Prirodni šampon',650,0,60,9,9),
(10,'Slika', 'Unikatna slika autora.',30200,5,18,10,10);


-- IZNOS = kolicina x iznos iz stavke

INSERT INTO NARUDZBINA(IdNar, IdKor, Datum, Vreme, Iznos)
VALUES
(1,2,'2023-01-10','10:15:00',400),
(2,3,'2023-03-12','12:30:00',6750),
(3,4,'2023-06-05','14:45:00',9025),
(4,5,'2023-09-18','18:20:00',1200),
(5,6,'2024-01-22','09:10:00',6000),
(6,7,'2024-04-11','16:00:00',16740),
(7,8,'2024-07-30','20:40:00',6600),
(8,9,'2024-10-03','11:50:00',50600),
(9,10,'2025-02-14','13:25:00',650),
(10,1,'2025-05-21','19:35:00',28690);


-- IZNOS = cena − (cena × popust%)

INSERT INTO STAVKA(IdNar, IdArt, Iznos, Kolicina) VALUES
(1, 1, 200, 2),
(2, 2, 6750, 1),
(3, 3, 9025, 1),
(4, 4, 1200, 1),
(5, 5, 6000, 1),
(6, 6, 16740, 1),
(7, 7, 2200, 3),
(8, 8, 50600, 1),
(9, 9, 650, 1),
(10, 10, 28690, 1);


INSERT INTO KORPA (IdKor, IdArt, Kolicina) VALUES
(1, 2, 1),
(2, 3, 1),
(3, 4, 2),
(4, 5, 1),
(5, 6, 1),
(6, 7, 3),
(7, 8, 1),
(8, 9, 2),
(9, 10, 1),
(10, 1, 4);


INSERT INTO RECENZIJA (IdKor, IdArt, Ocena, Opis, Datum, Vreme) VALUES
(2, 1, 5, 'Odlična čokolada!', '2023-01-12', '12:05:00'),
(3, 2, 4, 'Jakna je topla, ali malo skuplja.', '2023-03-13', '13:10:00'),
(4, 3, 5, 'Patike su super za trčanje.', '2023-06-06', '15:20:00'),
(5, 4, 3, 'Priča je okej, ali nije moj fazon.', '2023-09-19', '18:55:00'),
(6, 5, 5, 'Tegovi vrh kvalitet.', '2024-01-23', '10:10:00'),
(7, 6, 4, 'Zadovoljni smo stolom.', '2024-04-12', '16:25:00'),
(8, 7, 4, 'Lutka je slatka, detetu se sviđa.', '2024-07-31', '20:55:00'),
(9, 8, 5, 'Laptop radi brzo, prezadovoljna.', '2024-10-04', '12:30:00'),
(10, 9, 2, 'Šampon mi nije baš odgovarao.', '2025-02-15', '13:40:00'),
(1, 10, 5, 'Slika je prelepa uživo.', '2025-05-22', '19:50:00');





