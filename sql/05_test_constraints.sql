INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    999, 'Test', 'Poprawny', '99010112345', '+48555666777', 'test.poprawny@gmail.com',
    NULL, '1A', NULL, '35-001');

-- 1b. Poprawne wejście do klubu (bez godziny wyjścia i bez szafki - oba NULL)
INSERT INTO wejscia_do_klubu (
    ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta
) VALUES (
    999, DATE '2026-12-20', NULL, NULL, 999
);

-- Posprzątanie po testach poprawnych (żeby nie zaśmiecać bazy)
DELETE FROM wejscia_do_klubu WHERE ID_wejscia = 999;
DELETE FROM Klienci WHERE ID_klienta = 999;
COMMIT;

-- ---------------------------------------------------------------------
-- 2. TESTY PRIMARY KEY (oczekiwany błąd: ORA-00001)
-- ---------------------------------------------------------------------

-- 2a. Duplikat klucza głównego ID_klienta = 1 (naruszenie KLIENCI_PK)
INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    1, 'Duplikat', 'Klucza', '99010199999', '+48500999888', 'duplikat.pk@gmail.com',
    'Testowa', '5', NULL, '35-001');

-- 2b. Duplikat złożonego klucza głównego w zapisy_na_zajecia (naruszenie ZAPISY_NA_ZAJECIA_PK)
INSERT INTO zapisy_na_zajecia (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
VALUES (DATE '2026-12-20', 1, 1);

-- 3a. Próba wstawienia klienta z nieistniejącym kodem pocztowym 
INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    998, 'Brak', 'Kodu', '99020212345', '+48500888777', 'brak.kodu@gmail.com',
    'Kwiatowa', '2', NULL, '99-999'
);

-- 3b. Próba usunięcia kodu pocztowego używanego przez klientów 
DELETE FROM kody_pocztowe WHERE kod_pocztowy = '35-001';

-- 4a. Zdublowany numer PESEL należący już do klienta ID = 1 (naruszenie KLIENCI_PESEL_UQ)
INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    998, 'Inny', 'Klient', '01234567890', '+48500777666', 'inny.klient@gmail.com',
    'Polna', '3', NULL, '35-001'
);

-- 5a. Brak wymaganego imienia klienta (ORA-01400)
INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    998, NULL, 'Bezimienny', '99030312345', '+48500666555', 'bez.imienia@gmail.com',
    'Polna', '3', NULL, '35-001'
);

-- 6a. Zły format PESEL - za krótki (naruszenie KLIENCI_PESEL_CHK)
INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    998, 'Zly', 'Pesel', '12345', '+48500666555', 'zly.pesel@gmail.com',
    'Polna', '3', NULL, '35-001');

-- 6b. Zły format e-maila - brak znaku @ (naruszenie KLIENCI_EMAIL_CHK)
INSERT INTO Klienci (
    ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email,
    ulica, nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy
) VALUES (
    998, 'Zly', 'Email', '99040412345', '+48500666555', 'zly.email.pl',
    'Polna', '3', NULL, '35-001'
);

-- 6c. Zły format kodu pocztowego - brak myślnika (naruszenie KODY_POCZTOWE_FORMAT_CHK)
INSERT INTO kody_pocztowe (kod_pocztowy, miasto)
VALUES ('35001', 'Rzeszów');
-- 6d. Niedozwolony status karnetu spoza listy IN (naruszenie KARNETY_STATUS_CHK)
INSERT INTO karnety (
    ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu,
    Klienci_ID_klienta, Pracownicy_ID_pracownika,
    rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji
) VALUES (
    998, DATE '2026-12-01', DATE '2026-12-01', DATE '2026-12-31', 'Zawieszony',
    1, 1, 1, NULL);
-- 6e. Data ważności końcowa wcześniejsza niż początkowa (naruszenie KARNETY_DATY_CHK)
INSERT INTO karnety (
    ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu,
    Klienci_ID_klienta, Pracownicy_ID_pracownika,
    rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji
) VALUES (
    998, DATE '2026-12-01', DATE '2026-12-10', DATE '2026-12-05', 'Aktywny',
    1, 1, 1, NULL);
-- 6f. Ujemna kwota płatności (naruszenie PLATNOSCIKWOTA_CHK)
INSERT INTO platnosci (
    ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci,
    karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci
) VALUES (
    998, -50.00, DATE '2026-12-10', 'Opłacona', 1, 1);
-- 6g. Niedozwolony stan techniczny sprzętu (naruszenie SPRZET_STAN_CHK)
INSERT INTO sprzet (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
VALUES (998, 'Rowerek', 'Technogym', 'Zepsuty', 1);