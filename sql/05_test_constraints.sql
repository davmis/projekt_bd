-- test check, ujemny numer sali. Oczekiwany blad: ORA-02290
INSERT INTO sale (numer_sali, przeznaczenie_sali, maks_liczba_osob)
	VALUES (-5, 'Test', 150);

-- zly format kodu pocztowego (bez myslnika). Oczekiwany blad: ORA-02290
INSERT INTO KODY_POCZTOWE (kod_pocztowy, miasto)
	VALUES ('351140', 'Warszawa');

-- duplikat id stanowiska. Oczekiwany blad: ORA-00001
INSERT INTO STANOWISKA (ID_stanowiska, nazwa_stanowiska)
	VALUES (1, 'Ochroniarz');

-- powtorzona nazwa stanowiska 'trener'. Oczekiwany blad: ORA-00001
INSERT INTO STANOWISKA (ID_stanowiska, nazwa_stanowiska)
	VALUES (99, 'Trener');

--pusta nazwa stanowiska. Oczekiwany blad: ORA-01400
INSERT INTO stanowiska (ID_stanowiska, nazwa_stanowiska)
	VALUES (98, NULL);

-- nieistniejaca sala nr 67 dla sprzetu. Oczekiwany blad: ORA-02291
INSERT INTO SPRZET (ID_sprzetu, nazwa_sprzetu, producent, stan_techniczny, sale_numer_sali)
	VALUES (999, 'Test', 'Producent1', 'Sprawny', 67);

--proba usuniecia uzywanego stanowiska. Oczekiwany blad: ORA-02292
DELETE FROM stanowiska WHERE ID_STANOWISKA = 1;

-- cyfry w imieniu pracownika. Oczekiwany blad: ORA-02290
INSERT INTO PRACOWNICY (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (99, 'Adam123', 'Kowal', '+48123456789', 'adam@gmail.com', 1);

-- ujemna kwota platnosci. Oczekiwany blad: ORA-02290
INSERT INTO PLATNOSCI (ID_platnosci, kwota_transakcji, data_platnosci, status_platnosci,
    karnety_ID_karnetu, rodzaj_platnosci_ID_rodzaju_platnosci)
    VALUES (99, -50, DATE '2026-12-15', 'Opłacona', 1, 1);

-- karnet w ktorym wazny_do < wazny_od. Oczekiwany blad: ORA-02290
INSERT into KARNETY (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu,
    Klienci_ID_klienta, Pracownicy_ID_pracownika,
    rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
    VALUES (99, DATE '2026-12-15', DATE '2026-12-15', DATE '2026-12-13', 'Aktywny', 1, 1, 1, 1);

--ta sama sala i ta sama data zajec. Oczekiwany blad: ORA-00001
INSERT INTO ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania,
    Pracownicy_ID_pracownika, sale_numer_sali)
    VALUES (999, 'duplikat', DATE '2026-12-27', 60, 2, 1);

INSERT INTO ZAJECIA_GRUPOWE (ID_zajec, nazwa_zajec, data_zajec, czas_trwania,
    Pracownicy_ID_pracownika, sale_numer_sali)
    VALUES (998, 'duplikat2', DATE '2026-12-27', 60, 3, 1);

DELETE FROM ZAJECIA_GRUPOWE WHERE ID_zajec = 999;

-- zly pesel (za krotki). Oczekiwany blad: ORA-02290
INSERT INTO KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, 
	nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (99, 'Anna', 'Testowa', '12345', '+48111222333', 'testowa_anka@gmail.com', 'Staszica', '67', NULL, '35-001');

-- zly e-mail (bez @). Oczekiwany blad: ORA-02290
INSERT INTO KLIENCI (ID_klienta, imie, nazwisko, PESEL, nr_telefonu, email, ulica, 
	nr_budynku, nr_mieszkania, kody_pocztowe_kod_pocztowy)
	VALUES (989, 'Basia', 'Testowa', '12345678912', '+48111222433', 'testowa_basia_gmail.com', 'Staszica', '68', NULL, '35-001');

-- nieistniejacy status (zawieszony). Oczekiwany blad: ORA-02290
INSERT INTO karnety (ID_karnetu, data_zakupu, wazny_od, wazny_do, status_karnetu,
    Klienci_ID_klienta, Pracownicy_ID_pracownika,
    rodzaje_karnetow_ID_rodzaju_karnetu, promocje_id_promocji)
    VALUES (998, DATE '2026-12-26', DATE '2026-12-26', DATE '2027-01-27', 'Zawieszony', 1, 1, 1, null);

--wyjscie przed wejsciem. Oczekiwany blad: ORA-02290
INSERT INTO WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (998, TO_DATE('2026-12-26 18:00', 'YYYY-MM-DD HH24:MI'), 
	TO_DATE('2026-12-26 16:30', 'YYYY-MM-DD HH24:MI'), 10, 1);

-- duplikat klucza zlozonego. Oczekiwany blad: ORA-00001
INSERT INTO ZAPISY_NA_ZAJECIA (data_zapisu, Klienci_ID_klienta, zajecia_grupowe_ID_zajec)
	VALUES (DATE '2026-12-20', 1, 1);

--poprawne dane
INSERT INTO PRACOWNICY (ID_pracownika, imie, nazwisko, nr_telefonu, email, stanowiska_ID_stanowiska)
	VALUES (99, 'Adam', 'Kowal', '+48123456789', 'Adam@gmail.com', 1);

INSERT INTO WEJSCIA_DO_KLUBU (ID_wejscia, data_czas_wejscia, data_czas_wyjscia, nr_szafki, Klienci_ID_klienta)
	VALUES (99, TO_DATE('2026-12-20 18:00', 'YYYY-MM-DD HH24:MI'), NULL, NULL, 1);
	
DELETE FROM wejscia_do_klubu WHERE ID_wejscia = 99;

DELETE FROM pracownicy WHERE ID_PRACOWNIKA = 99;
COMMIT;
