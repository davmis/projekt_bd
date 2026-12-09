-- 1. Klienci mieszkający w Rzeszowie
SELECT k.imie, k.nazwisko, k.ulica, kp.kod_pocztowy
FROM Klienci k
JOIN kody_pocztowe kp ON k.kody_pocztowe_kod_pocztowy = kp.kod_pocztowy
WHERE kp.miasto = 'Rzeszów';
-- 2. Aktywne karnety z danymi klienta, rodzajem karnetu i datą wygaśnięcia
SELECT k.imie, k.nazwisko, rk.nazwa_karnetu, ka.wazny_do
FROM Klienci k
JOIN karnety ka ON k.ID_klienta = ka.Klienci_ID_klienta
JOIN rodzaje_karnetow rk ON ka.rodzaje_karnetow_ID_rodzaju_karnetu = rk.ID_rodzaju_karnetu
WHERE ka.status_karnetu = 'Aktywny';
-- 3. Opłacone transakcje BLIK na kwotę powyżej 150 zł
SELECT pl.ID_platnosci, pl.kwota_transakcji, pl.data_platnosci
FROM platnosci pl
JOIN rodzaj_platnosci rp ON pl.rodzaj_platnosci_ID_rodzaju_platnosci = rp.ID_rodzaju_platnosci
WHERE rp.typ_platnosci = 'BLIK'
  AND pl.status_platnosci = 'Opłacona'
  AND pl.kwota_transakcji > 150;

-- 4. Sprzęt w serwisie wraz z numerem i przeznaczeniem sali
SELECT sp.nazwa_sprzetu, sp.producent, sa.numer_sali, sa.przeznaczenie_sali
FROM sprzet sp
JOIN sale sa ON sp.sale_numer_sali = sa.numer_sali
WHERE sp.stan_techniczny = 'W serwisie';
-- 5. Pracownicy zatrudnieni na stanowisku rrener
SELECT pr.imie, pr.nazwisko, pr.nr_telefonu, pr.email
FROM Pracownicy pr
JOIN stanowiska st ON pr.stanowiska_ID_stanowiska = st.ID_stanowiska
WHERE st.nazwa_stanowiska = 'Trener';
-- 6. Harmonogram zajęć grupowych w salach o w ktorej moze byc wiecej niz 20 osob
SELECT zg.nazwa_zajec, zg.data_zajec, zg.czas_trwania, sa.numer_sali, sa.maks_liczba_osob
FROM zajecia_grupowe zg
JOIN sale sa ON zg.sale_numer_sali = sa.numer_sali
WHERE sa.maks_liczba_osob >= 20;

-- 7. Klienci zapisani na zajęcia grupowe o ID_zajec = 1
SELECT k.imie, k.nazwisko, zz.data_zapisu
FROM Klienci k
JOIN zapisy_na_zajecia zz ON k.ID_klienta = zz.Klienci_ID_klienta
WHERE zz.zajecia_grupowe_ID_zajec = 1;

-- 8. Łączny przychód z oplaconych wplat w podziale na rodzaj płatności
SELECT rp.typ_platnosci, SUM(pl.kwota_transakcji) AS laczny_przychod
FROM platnosci pl
JOIN rodzaj_platnosci rp ON pl.rodzaj_platnosci_ID_rodzaju_platnosci = rp.ID_rodzaju_platnosci
WHERE pl.status_platnosci = 'Opłacona'
GROUP BY rp.typ_platnosci;

-- 9. Liczba zapisanych uczestników dla kazdych zajec grupowych
SELECT zg.ID_zajec, zg.nazwa_zajec, COUNT(zz.Klienci_ID_klienta) AS liczba_uczestnikow
FROM zajecia_grupowe zg
JOIN zapisy_na_zajecia zz ON zg.ID_zajec = zz.zajecia_grupowe_ID_zajec
GROUP BY zg.ID_zajec, zg.nazwa_zajec;
-- 10. Identyfikatory klientów, którzy nigdy nie zapisali się na żadne zajęcia (różnica zbiorów)
SELECT ID_klienta FROM Klienci
MINUS
SELECT Klienci_ID_klienta FROM zapisy_na_zajecia;
-- 11. Klienci aktualnie przebywający na siłowni (jeszcze nie wyszli, więc data_czas_wyjscia IS NULL)
SELECT k.imie, k.nazwisko, w.data_czas_wejscia, w.nr_szafki
FROM wejscia_do_klubu w
JOIN Klienci k ON w.Klienci_ID_klienta = k.ID_klienta
WHERE w.data_czas_wyjscia IS NULL;

-- 12. Zestawienie karnetów z opcjonalną promocją (LEFT JOIN pokaże też karnety bez zniżki)
SELECT k.imie, k.nazwisko, rk.nazwa_karnetu, rk.cena_regularna,
       NVL(p.nazwa_promocji, 'Brak promocji') AS promocja,
       NVL(p.procent_znizki, 0) AS znizka_procent
FROM karnety ka
JOIN Klienci k ON ka.Klienci_ID_klienta = k.ID_klienta
JOIN rodzaje_karnetow rk ON ka.rodzaje_karnetow_ID_rodzaju_karnetu = rk.ID_rodzaju_karnetu
LEFT JOIN promocje p ON ka.promocje_id_promocji = p.id_promocji;