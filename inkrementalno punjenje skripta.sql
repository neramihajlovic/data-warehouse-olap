INSERT INTO MESTO (IdMes, Mesto) VALUES
(11,'Kruševac'),
(12,'Ćuprija');

INSERT INTO KORISNIK(IdKor, Ime, Prezime, Mobilni, Email, Godiste, Pol, IdM) VALUES
(11,'Sofija','Savić','061112211','teodora@gmail.com',2003,'Ž',11),
(12,'Marko','Marović','061229922','marko@gmail.com',1985,'M',12);

INSERT INTO KATEGORIJA(IdKat, Naziv) VALUES
(11,'Auto oprema'),
(12,'Kućni aparati');

INSERT INTO ARTIKAL(IdArt, Naziv, Opis, Cena, Popust, Kolicina, IdKor, IdKat) VALUES
(11,'Punjač','USB punjač za auto',1200,10,30,11,11),
(12,'Mikser','Ručni kuhinjski mikser',4500,5,18,12,12);


-- NOVE NARUDŽBINE (samo jednom)
INSERT INTO NARUDZBINA(IdNar, IdKor, Datum, Vreme, Iznos) VALUES
(11, 11, CURDATE(), '16:40:00', 1080),
(12, 12, CURDATE(), '16:45:00', 4275);


-- STAVKA (SAMO JEDAN INSERT – bez dupliranja)
INSERT INTO STAVKA(IdNar, IdArt, Iznos, Kolicina) VALUES
(11, 11, 1080, 1),
(12, 12, 4275, 1);


INSERT INTO KORPA (IdKor, IdArt, Kolicina) VALUES
(11, 1, 2),
(12, 8, 1);


INSERT INTO RECENZIJA (IdKor, IdArt, Ocena, Opis, Datum, Vreme) VALUES
(11, 11, 5, 'Punjač radi savršeno u kolima.', CURDATE(), '16:48:00'),
(12, 12, 4, 'Mikser dobar za svakodnevnu upotrebu.', CURDATE(), '16:50:00');