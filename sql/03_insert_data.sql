INSERT INTO kody_pocztowe (kod_pocztowy, miasto)
VALUES ('35-001', 'Rzeszów');

INSERT INTO kody_pocztowe (kod_pocztowy, miasto)
VALUES ('37-400', 'Nisko');

INSERT INTO stanowiska (ID_stanowiska, nazwa_stanowiska)
VALUES (1, 'Recepcjonista');

INSERT INTO stanowiska (ID_stanowiska, nazwa_stanowiska)
VALUES (2, 'Trener');

INSERT INTO rodzaj_platnosci (ID_rodzaju_platnosci, typ_platnosci)
VALUES (1, 'BLIK');

INSERT INTO rodzaj_platnosci (ID_rodzaju_platnosci, typ_platnosci)
VALUES (2, 'Karta płatnicza');

INSERT INTO rodzaje_karnetow (ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna, dni_waznosci)
VALUES (1, 'Open Miesięczny', 180.00, 30);

INSERT INTO promocje (id_promocji, nazwa_promocji, procent_znizki)
VALUES (1, 'Zniżka studencka', 10);

INSERT INTO sale (numer_sali, przeznaczenie_sali, maks_liczba_osob)
VALUES (1, 'Fitness i zajęcia grupowe', 25);

INSERT INTO sale (numer_sali, przeznaczenie_sali, maks_liczba_osob)
VALUES (2, 'Strefa wolnych ciężarów', 15);

INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    1, 'Jan', 'Kowalski', '01234567890', '+48500100200', 'jan.kowalski@gmail.com',
    'Akademicka', '10', '4', '35-001'
);

INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    2, 'Anna', 'Nowak', '02234567891', '+48500100201', 'anna.nowak@gmail.com',
    NULL, '24', NULL, '37-400'
);

INSERT INTO Pracownicy (
    ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska
) VALUES (
    1, 'Piotr', 'Zieliński', '+48600100200', 'piotr.zielinski@silownia.pl', 1
);

INSERT INTO Pracownicy (
    ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska
) VALUES (
    2, 'Katarzyna', 'Wójcik', '+48600100201', 'katarzyna.wojcik@silownia.pl', 2
);

INSERT INTO sprzet (
    ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali
) VALUES (
    1, 'Bieżnia treningowa', 'Technogym', 'W serwisie', 1
);

INSERT INTO sprzet (
    ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali
) VALUES (
    2, 'Sztanga olimpijska', 'Eleiko', 'Sprawny', 2
);

INSERT INTO karnety (
    ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu,
    Klienci_ID_klienta, Pracownicy_ID_pracownika,
    rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji
) VALUES (
    1, DATE '2026-12-01', DATE '2026-12-01', DATE '2026-12-31', 'Aktywny',
    1, 1, 1, 1
);

INSERT INTO platnosci (
    ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci,
    karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci
) VALUES (
    1, 162.00, DATE '2026-12-01', 'Opłacona', 1, 1
);


COMMIT;

-- nowe kody
INSERT INTO KODY_POCZTOWE (kod_pocztowy, miasto)
	VALUES ('35-010', 'Rzeszów');
INSERT into kody_pocztowe (kod_pocztowy, miasto)
	VALUES ('35-310', 'Rzeszów');
INSERT INTO kody_pocztowe (kod_pocztowy, miasto)
	VALUES ('37-100', 'Łańcut');
INSERT INTO KODY_POCZTOWE (kod_pocztowy, miasto)
	VALUES ('39-300', 'Mielec');
INSERT into KODY_POCZTOWE (kod_pocztowy, miasto)
	VALUES ('38-400', 'Krosno');
INSERT INTO kody_pocztowe (kod_pocztowy, miasto)
	VALUES ('37-450', 'Stalowa Wola');
INSERT INTO KODY_POCZTOWE (kod_pocztowy, miasto)
	VALUES ('30-001', 'Kraków');

-- nowi klienci
INSERT INTO KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (3, 'Marek', 'Wiśniewski', '98041205431', '+48501234567', 'marek.wisniewski@gmail.com', 'Rejtana', '18', '12', '35-310');

INSERT into Klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (4, 'Katarzyna', 'Zielińska', '01271508924', '602345678', 'kasia.zielinska@wp.pl', 'Lisa-Kuli', '5', '3', '35-010');

INSERT INTO klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (5, 'Tomasz', 'Kaczmarek', '95110304119', '+48789456123', 'tkaczmarek@onet.pl', 'Piłsudskiego', '34', '7', '35-001');

INSERT INTO KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (6, 'Julia', 'Mazur', '03220807642', '512987654', 'julia.mazur03@gmail.com', 'Grunwaldzka', '11A', NULL, '37-100');

INSERT into klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (7, 'Michał', 'Wójcik', '99081903315', '+48691222333', 'm.wojcik99@o2.pl', 'Niepodległości', '42', '15', '39-300');

INSERT INTO Klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (8, 'Weronika', 'Dąbrowska', '00251106288', '721444555', 'wera.dabrowska@gmail.com', 'Kwiatkowskiego', '22B', '6', '35-310');

INSERT INTO KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (9, 'Jakub', 'Lewandowski', '97012409873', '+48530111999', 'kuba.lewy@interia.pl', NULL, '145', NULL, '38-400');

INSERT into KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (10, 'Natalia', 'Kamińska-Bąk', '02290501126', '664777888', 'natalia.kb@gmail.com', 'Okulickiego', '9', '21', '37-450');

INSERT INTO klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (11, 'Kamil', 'Szymański', '96063002557', '+48508909101', 'kamil.szymanski@wp.pl', 'Dąbrowskiego', '61', '2', '35-010');

INSERT INTO Klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (12, 'Oliwia', 'Kowalczyk', '04211708340', '570123987', 'oliwia.kow@gmail.com', 'Karmelicka', '14', '8', '30-001');

INSERT into klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (13, 'Bartosz', 'Jankowski', '94091407413', '+48605888111', 'bartek.jankowski@o2.pl', 'Sandomierska', '7', NULL, '37-400');

INSERT INTO KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (14, 'Zuzanna', 'Piotrowska', '01312205964', '503654321', 'zuza.piotrowska@gmail.com', 'Hetmańska', '28', '19', '35-001');

INSERT INTO klienci (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (15, 'Dawid', 'Grabowski', '99120103691', '+48792333444', 'dawid.grab@interia.pl', NULL, '52', NULL, '37-100');

COMMIT;

-- dodatkowe stanowiska
INSERT INTO STANOWISKA (ID_stanowiska, nazwa_stanowiska)
	VALUES (3, 'Manager');
INSERT into stanowiska (ID_stanowiska, nazwa_stanowiska)
	VALUES (4, 'Konserwator');
INSERT INTO stanowiska (ID_stanowiska, nazwa_stanowiska)
	VALUES (5, 'Instruktor fitness');

-- reszta metod platnosci
INSERT INTO RODZAJ_PLATNOSCI (ID_rodzaju_platnosci, typ_platnosci)
	VALUES (3, 'Gotówka');
INSERT into rodzaj_platnosci (ID_rodzaju_platnosci, typ_platnosci)
	VALUES (4, 'Przelew');

-- rodzaje karnetow
INSERT INTO RODZAJE_KARNETOW (ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna, dni_waznosci)
	VALUES (2, 'Open Kwartalny', 480.00, 90);
INSERT into rodzaje_karnetow (ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna, dni_waznosci)
	VALUES (3, 'Open Roczny', 1650.00, 365);
INSERT INTO rodzaje_karnetow (ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna, dni_waznosci)
	VALUES (4, 'Poranny Miesięczny', 120.00, 30);
INSERT INTO RODZAJE_KARNETOW (ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna, dni_waznosci)
	VALUES (5, 'Studencki Open', 140.00, 30);
INSERT into rodzaje_karnetow (ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna, dni_waznosci)
	VALUES (6, 'Wejście Jednorazowe', 35.00, 1);

-- promocje
INSERT INTO PROMOCJE (id_promocji, nazwa_promocji, procent_znizki)
	VALUES (2, 'Black Friday', 25);
INSERT into promocje (id_promocji, nazwa_promocji, procent_znizki)
	VALUES (3, 'Noworoczny Start', 15);
INSERT INTO promocje (id_promocji, nazwa_promocji, procent_znizki)
	VALUES (4, 'Karnet dla pary', 20);
INSERT INTO PROMOCJE (id_promocji, nazwa_promocji, procent_znizki)
	VALUES (5, 'Stały klient', 5);

-- dodatkowe sale
INSERT INTO sale (numer_sali, przeznaczenie_sali, maks_liczba_osob)
	VALUES (3, 'Strefa cardio', 30);
INSERT into SALE (numer_sali, przeznaczenie_sali, maks_liczba_osob)
	VALUES (4, 'Sala crossfit', 20);
INSERT INTO SALE (numer_sali, przeznaczenie_sali, maks_liczba_osob)
	VALUES (5, 'Sala sztuk walki', 16);
INSERT into sale (numer_sali, przeznaczenie_sali, maks_liczba_osob)
	VALUES (6, 'Studio jogi i stretchingu', 18);

-- nowi pracownicy
INSERT INTO PRACOWNICY (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (3, 'Michał', 'Nowicki', '+48601200300', 'michal.nowicki@silownia.pl', 2);
INSERT into Pracownicy (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (4, 'Karolina', 'Mazur', '602300400', 'karolina.mazur@silownia.pl', 2);
INSERT INTO pracownicy (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (5, 'Paweł', 'Krawczyk', '+48603400500', 'pawel.krawczyk@silownia.pl', 1);
INSERT INTO PRACOWNICY (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (6, 'Agnieszka', 'Bąk', '604500600', 'agnieszka.bak@silownia.pl', 3);
INSERT into pracownicy (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (7, 'Rafał', 'Dudek', '+48605600700', 'rafal.dudek@silownia.pl', 4);
INSERT INTO Pracownicy (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (8, 'Magdalena', 'Król', '606700800', 'magda.krol@silownia.pl', 5);

-- reszta sprzetu
INSERT INTO SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (3, 'Rower stacjonarny', 'Technogym', 'Sprawny', 3);
INSERT into sprzet (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (4, 'Orbitrek magnetyczny', 'Life Fitness', 'W serwisie', 3);
INSERT INTO sprzet (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (5, 'Ergometr wioślarski', 'Concept2', 'Sprawny', 4);
INSERT INTO SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (6, 'Ławka płaska', 'Marbo Sport', 'Sprawny', 2);
INSERT into SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (7, 'Atlas treningowy', 'Matrix', 'W serwisie', 2);
INSERT INTO sprzet (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (8, 'Bieżnia profesjonalna', 'Life Fitness', 'Sprawny', 3);
INSERT INTO SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (9, 'Zestaw kettli', 'Eleiko', 'Sprawny', 4);
INSERT into sprzet (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (10, 'Worek bokserski', 'Bushido', 'Sprawny', 5);
INSERT INTO SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (11, 'Steper mechaniczny', 'Kettler', 'Wycofany', 1);
INSERT into sprzet (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (12, 'Maty do jogi komplet', 'Reebok', 'Sprawny', 6);

-- karnety (klient 15 bez karnetu)
INSERT INTO KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (2, DATE '2026-10-01', DATE '2026-10-01', DATE '2026-10-31', 'Wygasły', 1, 1, 1, NULL);
INSERT into karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (3, DATE '2026-11-28', DATE '2026-12-01', DATE '2027-02-28', 'Aktywny', 2, 5, 2, 2);
INSERT INTO karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (4, DATE '2026-12-02', DATE '2026-12-02', DATE '2027-12-02', 'Aktywny', 3, 1, 3, 5);
INSERT INTO KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (5, DATE '2026-12-03', DATE '2026-12-05', DATE '2027-01-04', 'Aktywny', 4, 5, 5, 1);
INSERT into KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (6, DATE '2026-12-04', DATE '2026-12-04', DATE '2027-01-03', 'Aktywny', 5, 1, 1, NULL);
INSERT INTO karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (7, DATE '2026-11-01', DATE '2026-11-01', DATE '2026-12-01', 'Wygasły', 6, 5, 4, NULL);
INSERT INTO KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (8, DATE '2026-12-05', DATE '2026-12-06', DATE '2027-03-06', 'Aktywny', 7, 1, 2, 4);
INSERT into karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (9, DATE '2026-12-06', DATE '2026-12-06', DATE '2027-01-05', 'Aktywny', 8, 5, 1, NULL);
INSERT INTO karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (10, DATE '2026-12-07', DATE '2026-12-07', DATE '2026-12-08', 'Wygasły', 9, 1, 6, NULL);
INSERT INTO KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (11, DATE '2026-12-08', DATE '2026-12-10', DATE '2027-01-09', 'Aktywny', 10, 5, 5, 1);
INSERT into KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (12, DATE '2026-12-09', DATE '2026-12-09', DATE '2027-01-08', 'Anulowany', 11, 1, 1, NULL);
INSERT INTO karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (13, DATE '2026-12-10', DATE '2026-12-10', DATE '2027-03-10', 'Aktywny', 12, 5, 2, 3);
INSERT INTO KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (14, DATE '2026-12-11', DATE '2026-12-12', DATE '2027-01-11', 'Aktywny', 13, 1, 1, NULL);
INSERT into karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu, Klienci_ID_klienta, Pracownicy_ID_pracownika, rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
	VALUES (15, DATE '2026-12-12', DATE '2026-12-12', DATE '2027-12-12', 'Aktywny', 14, 5, 3, 2);

-- platnosci (w tym raty i jedna odrzucona + ponowiona)
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (2, 180.00, DATE '2026-10-01', 'Opłacona', 2, 2);
INSERT into platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (3, 360.00, DATE '2026-11-28', 'Opłacona', 3, 1);
INSERT INTO platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (4, 783.75, DATE '2026-12-02', 'Opłacona', 4, 4);
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (5, 783.75, DATE '2026-12-15', 'Oczekująca', 4, 4);
INSERT into PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (6, 126.00, DATE '2026-12-03', 'Opłacona', 5, 1);
INSERT INTO platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (7, 180.00, DATE '2026-12-04', 'Odrzucona', 6, 1);
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (8, 180.00, DATE '2026-12-04', 'Opłacona', 6, 2);
INSERT into platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (9, 120.00, DATE '2026-11-01', 'Opłacona', 7, 3);
INSERT INTO platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (10, 384.00, DATE '2026-12-05', 'Opłacona', 8, 1);
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (11, 180.00, DATE '2026-12-06', 'Opłacona', 9, 2);
INSERT into PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (12, 35.00, DATE '2026-12-07', 'Opłacona', 10, 3);
INSERT INTO platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (13, 126.00, DATE '2026-12-08', 'Opłacona', 11, 1);
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (14, 180.00, DATE '2026-12-09', 'Anulowana', 12, 2);
INSERT into platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (15, 408.00, DATE '2026-12-10', 'Opłacona', 13, 1);
INSERT INTO platnosci (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (16, 180.00, DATE '2026-12-11', 'Opłacona', 14, 3);
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci, karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
	VALUES (17, 1237.50, DATE '2026-12-12', 'Opłacona', 15, 4);

-- 12. Wejscia do klubu
INSERT INTO wejscia_do_klubu (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (1, TO_DATE('2026-12-09 18:15', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-09 19:30', 'YYYY-MM-DD HH24:MI'), 12, 1);
INSERT INTO WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (2, TO_DATE('2026-12-09 17:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-09 18:30', 'YYYY-MM-DD HH24:MI'), 15, 3);
INSERT into wejscia_do_klubu (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (3, TO_DATE('2026-12-10 08:30', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-10 09:45', 'YYYY-MM-DD HH24:MI'), 4, 4);
INSERT INTO wejscia_do_klubu (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (4, TO_DATE('2026-12-15 20:00', 'YYYY-MM-DD HH24:MI'), NULL, 22, 5);
INSERT INTO WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (5, TO_DATE('2026-11-25 16:30', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-11-25 17:50', 'YYYY-MM-DD HH24:MI'), NULL, 6);
INSERT into WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (6, TO_DATE('2026-12-11 18:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-11 19:20', 'YYYY-MM-DD HH24:MI'), 8, 7);
INSERT INTO wejscia_do_klubu (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (7, TO_DATE('2026-12-15 20:15', 'YYYY-MM-DD HH24:MI'), NULL, NULL, 8);
INSERT INTO WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (8, TO_DATE('2026-12-15 20:34', 'YYYY-MM-DD HH24:MI'), null, 19, 1);
INSERT into wejscia_do_klubu (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (9, TO_DATE('2026-12-13 17:30', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-13 18:45', 'YYYY-MM-DD HH24:MI'), 3, 10);
INSERT INTO wejscia_do_klubu (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (10, TO_DATE('2026-12-14 16:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-14 17:15', 'YYYY-MM-DD HH24:MI'), 11, 12);
INSERT INTO WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (11, TO_DATE('2026-12-15 19:10', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-15 20:30', 'YYYY-MM-DD HH24:MI'), 7, 14);

-- 13. Zajecia grupowe
INSERT INTO zajecia_grupowe (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (1, 'Trening obwodowy', TO_DATE('2026-12-10 18:00', 'YYYY-MM-DD HH24:MI'), 60, 2, 1);
INSERT INTO ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (2, 'Crossfit dla początkujących', TO_DATE('2026-12-11 17:30', 'YYYY-MM-DD HH24:MI'), 45, 3, 4);
INSERT into zajecia_grupowe (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (3, 'Joga poranna', TO_DATE('2026-12-12 08:30', 'YYYY-MM-DD HH24:MI'), 60, 8, 6);
INSERT INTO zajecia_grupowe (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (4, 'Boks techniczny', TO_DATE('2026-12-14 19:00', 'YYYY-MM-DD HH24:MI'), 75, 3, 5);
INSERT INTO ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (5, 'Interwały cardio', TO_DATE('2026-12-15 18:00', 'YYYY-MM-DD HH24:MI'), 45, 4, 3);
INSERT into ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (6, 'Zdrowy kręgosłup', TO_DATE('2026-12-16 17:00', 'YYYY-MM-DD HH24:MI'), 50, 8, 1);
INSERT INTO zajecia_grupowe (ID_zajec, nazwa_zajec, data_zajec, czas_trwania, Pracownicy_ID_pracownika, sale_numer_sali)
	VALUES (7, 'Stretching wieczorny', TO_DATE('2026-12-18 19:30', 'YYYY-MM-DD HH24:MI'), 45, 4, 6);

-- 14. Zapisy na zajecia (klienci 2, 6, 9, 11, 12, 15 bez zapisow; zajecia 7 bez uczestnikow)
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-09', 1, 1);
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-09', 3, 1);
INSERT into zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-09', 4, 1);
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-09', 5, 1);
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-10', 1, 2);
INSERT into ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-10', 5, 2);
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-10', 7, 2);
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-11', 4, 3);
INSERT into zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-11', 1, 3);
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-11', 8, 3);
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-11', 10, 3);
INSERT into ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-12', 3, 4);
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-12', 13, 4);
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-13', 7, 5);
INSERT into zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-13', 13, 5);
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-13', 14, 5);
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-14', 8, 6);
INSERT into ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-14', 10, 6);

COMMIT;

SELECT 'Klienci' AS tabela, COUNT(*) AS ile FROM Klienci
UNION ALL SELECT 'Karnety', COUNT(*) FROM karnety
UNION ALL SELECT 'Platnosci', COUNT(*) FROM platnosci
UNION ALL SELECT 'Zapisy', COUNT(*) FROM zapisy_na_zajecia;
