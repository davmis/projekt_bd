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