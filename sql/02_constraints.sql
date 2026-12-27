-- 1. Unikalność
ALTER TABLE Klienci
	ADD CONSTRAINT klienci_pesel_uq UNIQUE (PESEL);
ALTER TABLE Klienci
    ADD CONSTRAINT klienci_email_uq UNIQUE (email);
ALTER TABLE Pracownicy
    ADD CONSTRAINT pracownicy_email_uq UNIQUE (email);
ALTER TABLE rodzaje_karnetow
    ADD CONSTRAINT rodzaje_karnetow_nazwa_uq UNIQUE (nazwa_karnetu);
ALTER TABLE rodzaj_platnosci
    ADD CONSTRAINT rodzaj_platnosci_typ_uq UNIQUE (typ_platnosci);
ALTER TABLE stanowiska
    ADD CONSTRAINT stanowiska_nazwa_uq UNIQUE (nazwa_stanowiska);
-- 2. Reguły sprawdzające
ALTER TABLE Klienci
    ADD CONSTRAINT klienci_pesel_chk CHECK (REGEXP_LIKE(PESEL, '^[0-9]{11}$'));
ALTER TABLE Klienci
    ADD CONSTRAINT klienci_email_chk CHECK (REGEXP_LIKE(email, '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'));
ALTER TABLE Pracownicy
    ADD CONSTRAINT pracownicy_email_chk CHECK (REGEXP_LIKE(email, '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'));
ALTER TABLE rodzaje_karnetow
    ADD CONSTRAINT rodzaje_karnetow_cena_chk CHECK (cena_regularna > 0);
ALTER TABLE rodzaje_karnetow
    ADD CONSTRAINT rodzaje_karnetow_dni_chk CHECK (dni_waznosci > 0);
ALTER TABLE promocje
    ADD CONSTRAINT promocje_znizka_chk CHECK (procent_znizki BETWEEN 1 AND 100);
ALTER TABLE karnety
    ADD CONSTRAINT karnety_daty_chk CHECK (wazny_do >= wazny_od);
ALTER TABLE platnosci
    ADD CONSTRAINT platnosci_kwota_chk CHECK (kwota_transakcji > 0);
ALTER TABLE sale
    ADD CONSTRAINT sale_limit_chk CHECK (maks_liczba_osob > 0);
ALTER TABLE zajecia_grupowe
    ADD CONSTRAINT zajecia_czas_chk CHECK (czas_trwania > 0);
ALTER TABLE wejscia_do_klubu
    ADD CONSTRAINT wejscia_daty_chk CHECK (data_czas_wyjscia IS NULL OR data_czas_wyjscia >= data_czas_wejscia);
-- 3. Uzupełnienie unikalności i reguł dziedzinowych
ALTER TABLE promocje
    ADD CONSTRAINT promocje_nazwa_uq UNIQUE (nazwa_promocji);
ALTER TABLE kody_pocztowe
    ADD CONSTRAINT kody_pocztowe_format_chk CHECK (REGEXP_LIKE(kod_pocztowy, '^[0-9]{2}-[0-9]{3}$'));
ALTER TABLE Klienci
    ADD CONSTRAINT klienci_tel_chk CHECK (REGEXP_LIKE(nr_telefonu, '^\+?[0-9]{9,12}$'));
ALTER TABLE Pracownicy
    ADD CONSTRAINT pracownicy_tel_chk CHECK (REGEXP_LIKE(nr_telefonu, '^\+?[0-9]{9,12}$'));
ALTER TABLE karnety
    ADD CONSTRAINT karnety_status_chk CHECK (status_karnetu IN ('Aktywny', 'Wygasły', 'Anulowany'));
ALTER TABLE karnety
    ADD CONSTRAINT karnety_zakup_chk CHECK (wazny_od >= data_zakupu);
ALTER TABLE platnosci
    ADD CONSTRAINT platnosci_status_chk CHECK (status_platnosci IN ('Opłacona', 'Oczekująca', 'Odrzucona', 'Anulowana'));
ALTER TABLE sprzet
    ADD CONSTRAINT sprzet_stan_chk CHECK (stan_techniczny IN ('Sprawny', 'W serwisie', 'Wycofany'));
ALTER TABLE wejscia_do_klubu
    ADD CONSTRAINT wejscia_szafka_chk CHECK (nr_szafki IS NULL OR nr_szafki > 0);

ALTER TABLE sale
	ADD CONSTRAINT sale_numer_chk CHECK (numer_sali > 0);
ALTER TABLE zajecia_grupowe
	ADD CONSTRAINT zajecia_grupowe_sala_uq UNIQUE (sale_numer_sali, data_zajec);
ALTER TABLE ZAJECIA_GRUPOWE
	ADD CONSTRAINT zajecia_grupowe_trener_uq UNIQUE (Pracownicy_ID_pracownika, data_zajec);
ALTER TABLE KLIENCI
	ADD CONSTRAINT klienci_imie_chk CHECK (REGEXP_LIKE(imie, '^[A-Za-zĄĆĘŁŃÓŚŹŻąćęłńóśźż -]+$'));
ALTER TABLE KLIENCI
	ADD CONSTRAINT klienci_nazwisko_chk CHECK (REGEXP_LIKE(nazwisko, '^[A-Za-zĄĆĘŁŃÓŚŹŻąćęłńóśźż -]+$'));
ALTER TABLE pracownicy
	ADD CONSTRAINT pracownicy_imie_chk CHECK (REGEXP_LIKE(imie, '^[A-Za-zĄĆĘŁŃÓŚŹŻąćęłńóśźż -]+$'));
ALTER TABLE pracownicy
	ADD CONSTRAINT pracownicy_nazwisko_chk CHECK (REGEXP_LIKE(nazwisko, '^[A-Za-zĄĆĘŁŃÓŚŹŻąćęłńóśźż -]+$'));

SELECT table_name, constraint_name, constraint_type
FROM user_constraints
WHERE constraint_type IN ('U', 'C')
  AND constraint_name NOT LIKE 'SYS\_%' ESCAPE '\'
ORDER BY table_name, constraint_name;