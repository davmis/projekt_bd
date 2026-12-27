INSERT INTO sale (numer_sali, przeznaczenie_sali, maks_liczba_osob)
	VALUES (-5, 'Test', 150);

INSERT INTO KODY_POCZTOWE (kod_pocztowy, miasto)
	VALUES ('351140', 'Warszawa');

INSERT INTO STANOWISKA (ID_stanowiska, nazwa_stanowiska)
	VALUES (1, 'Ochroniarz');

INSERT INTO STANOWISKA (ID_stanowiska, nazwa_stanowiska)
	VALUES (99, 'Trener');

INSERT INTO stanowiska (ID_stanowiska, nazwa_stanowiska)
	VALUES (98, NULL);

INSERT INTO SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (999, 'Test', 'Producent1', 'Sprawny', 67);

DELETE FROM stanowiska WHERE ID_STANOWISKA = 1;

INSERT INTO PRACOWNICY (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (99, 'Bolek123', 'Czub', '+48123456789', 'bolek@gmail.com', 1);

INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci,
    karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
    VALUES (99, -50, '2026-12-15', 'Opłacona', 1, 1);

INSERT into KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu,
    Klienci_ID_klienta, Pracownicy_ID_pracownika,
    rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
    VALUES (99, DATE '2026-12-15', DATE '2026-12-15', DATE '2026-12-13', 'Aktywny', 1, 1, 1, 1);

INSERT INTO ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania,
    Pracownicy_ID_pracownika, sale_numer_sali)
    VALUES (999, 'duplikat', DATE '2026-12-27', 60, 1, 1);

INSERT INTO ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania,
    Pracownicy_ID_pracownika, sale_numer_sali)
    VALUES (998, 'duplikat2', DATE '2026-12-27', 60, 2, 1);

DELETE FROM ZAJECIA_GRUPOWE WHERE ID_zajec = 999;

--poprawne dane
INSERT INTO PRACOWNICY (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (99, 'Bolek', 'Czub', '+48123456789', 'bolek@gmail.com', 1);

DELETE FROM pracownicy WHERE ID_PRACOWNIKA = 99;
COMMIT;