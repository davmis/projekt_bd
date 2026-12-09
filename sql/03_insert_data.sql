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
    1, 'Piotr', 'Zieliński', '+48600100200', 'piotr.zielinski@gmail.pl', 1
);

INSERT INTO Pracownicy (
    ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska
) VALUES (
    2, 'Katarzyna', 'Wójcik', '+48600100201', 'katarzyna.wojcik@gmail.pl', 2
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

INSERT INTO wejscia_do_klubu (
    ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta
) VALUES (
    1, DATE '2026-12-09', NULL, 12, 1
);

INSERT INTO zajecia_grupowe (
    ID_zajec, nazwa_zajec, data_zajec, czas_trwania,
    Pracownicy_ID_pracownika, sale_numer_sali
) VALUES (
    1, 'Trening obwodowy', DATE '2026-12-10', 60, 2, 1
);

INSERT INTO zapisy_na_zajecia (
    data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec
) VALUES (
    DATE '2026-12-09', 1, 1
);

COMMIT;