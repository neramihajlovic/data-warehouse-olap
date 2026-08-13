
USE `operativna-struktura`;

INSERT INTO MESTO (IdMes, Mesto) VALUES
(13,'Vršac'),
(14,'Zaječar');

INSERT INTO KORISNIK(IdKor, Ime, Prezime, Mobilni, Email, Godiste, Pol, IdM) VALUES
(13,'Milica','Jovanović','062130013','milica13@gmail.com',2001,'Ž',13),
(14,'Nikola','Petrović','062140014','nikola14@gmail.com',1992,'M',14);

INSERT INTO KATEGORIJA(IdKat, Naziv) VALUES
(13,'Sport'),
(14,'Kućna hemija');

INSERT INTO ARTIKAL(IdArt, Naziv, Opis, Cena, Popust, Kolicina, IdKor, IdKat) VALUES
(13,'Tegovi 5kg','Par tegova od 5kg',3000,0,12,13,13),
(14,'Univerzalni čistač','Sredstvo za čišćenje (1L)',450,10,60,14,14);

INSERT INTO NARUDZBINA(IdNar, IdKor, Datum, Vreme, Iznos) VALUES
(13, 13, CURDATE(), '17:40:00', 3000),
(14, 14, CURDATE(), '17:45:00', 405);

INSERT INTO STAVKA(IdNar, IdArt, Iznos, Kolicina) VALUES
(13, 13, 3000, 1),
(14, 14, 405, 1);

INSERT INTO KORPA (IdKor, IdArt, Kolicina) VALUES
(13, 14, 2),
(14, 13, 1);

INSERT INTO RECENZIJA (IdKor, IdArt, Ocena, Opis, Datum, Vreme) VALUES
(13, 13, 5, 'Tegovi kvalitetni i praktični.', CURDATE(), '17:48:00'),
(14, 14, 4, 'Čistač ok, miris malo jak.', CURDATE(), '17:50:00');
