USE `operativna-struktura`;

INSERT INTO MESTO (IdMes, Mesto) VALUES
(15,'Loznica'),
(16,'Bor');


INSERT INTO KORISNIK(IdKor, Ime, Prezime, Mobilni, Email, Godiste, Pol, IdM) VALUES
(15,'Ana','Stojanović','063150015','ana15@gmail.com',1999,'Ž',15),
(16,'Petar','Ilić','063160016','petar16@gmail.com',1988,'M',16);

INSERT INTO KATEGORIJA (IdKat, Naziv) VALUES
(15,'Igračke'),
(16,'Kancelarijski pribor');

INSERT INTO ARTIKAL(IdArt, Naziv, Opis, Cena, Popust, Kolicina, IdKor, IdKat) VALUES
(15,'Lego set','Kreativni lego set',5500,0,10,15,15),
(16,'Hemijska olovka','Plava hemijska olovka',120,0,200,16,16);


INSERT INTO NARUDZBINA(IdNar, IdKor, Datum, Vreme, Iznos)
VALUES
(15, 15, CURDATE(), '08:30:00', 5500),
(16, 16, CURDATE(), '11:15:00', 120);


INSERT INTO STAVKA(IdNar, IdArt, Iznos, Kolicina)
VALUES
(15, 15, 5500, 1),
(16, 16, 120, 1);


INSERT INTO RECENZIJA(IdKor, IdArt, Ocena, Opis, Datum, Vreme)
VALUES
(15, 15, 5, 'Odlična igračka, dete prezadovoljno.', CURDATE(), '14:00:00'),
(16, 16, 4, 'Jednostavna, ali solidna olovka.', CURDATE(), '21:10:00');
