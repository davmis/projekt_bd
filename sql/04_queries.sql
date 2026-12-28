--1 klienci mieszkajacy w rzeszowie
SELECT k.imie, k.nazwisko, k.ulica, kp.kod_pocztowy
FROM KLIENCI k 
JOIN KODY_POCZTOWE kp ON k.KODY_POCZTOWE_KOD_POCZTOWY = kp.KOD_POCZTOWY 
WHERE kp.MIASTO = 'Rzeszów';

--2 klienci z aktywnym karnetem
SELECT k.imie, k.nazwisko, rk.nazwa_karnetu, kt.wazny_do
FROM KLIENCI k 
JOIN KARNETY kt ON k.ID_KLIENTA = kt.KLIENCI_ID_KLIENTA 
JOIN RODZAJE_KARNETOW rk ON kt.RODZAJE_KARNETOW_ID_RODZAJU_KARNETU  = rk.ID_RODZAJU_KARNETU
WHERE kt.STATUS_KARNETU = 'Aktywny';

--3 oplacone transakcje blikiem na kwote wieksza niz 150 zl
SELECT p.ID_platnosci, p.kwota_transakcji, p.data_platnosci
FROM PLATNOSCI p 
JOIN RODZAJ_PLATNOSCI rp ON p.RODZAJ_PLATNOSCI_ID_RODZAJU_PLATNOSCI = rp.ID_RODZAJU_PLATNOSCI
WHERE rp.TYP_PLATNOSCI = 'BLIK' AND p.STATUS_PLATNOSCI = 'Opłacona' and p.KWOTA_TRANSAKCJI >150;

--4 sprzet ktory jest w serwisie
SELECT sp.nazwa_sprzetu, sp.producent, s.numer_sali, s.przeznaczenie_sali
FROM SALE s 
JOIN SPRZET sp ON s.NUMER_SALI = sp.SALE_NUMER_SALI 
WHERE sp.STAN_TECHNICZNY = 'W serwisie';

--5 pracownicy ktorzy sa trenerami
SELECT p.imie, p.nazwisko, p.nr_telefonu, p.email
FROM PRACOWNICY p 
JOIN STANOWISKA s ON p.STANOWISKA_ID_STANOWISKA = s.ID_STANOWISKA 
WHERE s.NAZWA_STANOWISKA  = 'Trener';

--6 zajecia w salach o pojemnosci co najmniej 20 osob
SELECT zg.nazwa_zajec, zg.data_zajec, zg.czas_trwania, s.numer_sali, s.maks_liczba_osob
FROM ZAJECIA_GRUPOWE zg 
JOIN SALE s ON zg.SALE_NUMER_SALI = s.NUMER_SALI 
WHERE s.MAKS_LICZBA_OSOB >= 20;

--7 klienci zapisani na zajecia o id = 1
SELECT k.imie, k.nazwisko, znz.data_zapisu
FROM KLIENCI k 
JOIN ZAPISY_NA_ZAJECIA znz ON k.ID_KLIENTA = znz.KLIENCI_ID_KLIENTA 
WHERE znz.ZAJECIA_GRUPOWE_ID_ZAJEC = 1;

--8 suma wplat w podziale na metody platnosci
SELECT rp.typ_platnosci, sum(p.kwota_transakcji) AS laczny_przychod
FROM PLATNOSCI p 
JOIN RODZAJ_PLATNOSCI rp ON p.RODZAJ_PLATNOSCI_ID_RODZAJU_PLATNOSCI = rp.ID_RODZAJU_PLATNOSCI
WHERE p.STATUS_PLATNOSCI = 'Opłacona'
GROUP BY rp.TYP_PLATNOSCI;

--9 liczba uczestnikow na zajeciach grupowych z zapisanymi osobami
SELECT zg.ID_zajec, zg.nazwa_zajec, count(znz.Klienci_ID_klienta) AS liczba_uczestnikow
FROM ZAJECIA_GRUPOWE zg 
JOIN ZAPISY_NA_ZAJECIA znz ON zg.ID_ZAJEC = znz.ZAJECIA_GRUPOWE_ID_ZAJEC
GROUP BY zg.ID_ZAJEC, zg.NAZWA_ZAJEC;

--10 klienci ktorzy nie sa zapisani na zadne zajecia
SELECT k.ID_klienta FROM KLIENCI k 
MINUS
SELECT znz.Klienci_ID_Klienta FROM ZAPISY_NA_ZAJECIA znz;

--11 klienci ktorzy dalej trenuja
SELECT k.imie, k.nazwisko, wdk.data_czas_wejscia, wdk.nr_szafki
FROM KLIENCI k 
JOIN WEJSCIA_DO_KLUBU wdk ON k.ID_KLIENTA = wdk.KLIENCI_ID_KLIENTA
WHERE wdk.DATA_CZAS_WYJSCIA IS NULL;

--12 zestawienie karnetow z opcjonalna promocja
SELECT k.imie, k.nazwisko, rk.nazwa_karnetu, rk.cena_regularna,
       NVL(p.nazwa_promocji, 'Brak promocji') AS promocja,
       NVL(p.procent_znizki, 0) AS znizka_procent
FROM karnety ka
JOIN Klienci k ON ka.Klienci_ID_klienta = k.ID_klienta
JOIN rodzaje_karnetow rk ON ka.rodzaje_karnetow_ID_rodzaju_karnetu = rk.ID_rodzaju_karnetu
LEFT JOIN promocje p ON ka.promocje_id_promocji = p.id_promocji;

--13 zajecia z co najmniej 3 uczestnikami posortowane malejaco
SELECT zg.ID_zajec, zg.nazwa_zajec, count(znz.Klienci_ID_klienta) AS liczba_uczestnikow
FROM ZAJECIA_GRUPOWE zg 
JOIN ZAPISY_NA_ZAJECIA znz ON zg.ID_ZAJEC = znz.ZAJECIA_GRUPOWE_ID_ZAJEC
GROUP BY zg.ID_ZAJEC, zg.NAZWA_ZAJEC
HAVING COUNT(znz.KLIENCI_ID_KLIENTA) >=3
ORDER BY LICZBA_UCZESTNIKOW DESC;

--14 zajecia na ktore nikt sie nie zapisal
SELECT zg.ID_zajec, zg.nazwa_zajec, zg.data_zajec
FROM ZAJECIA_GRUPOWE zg 
LEFT JOIN ZAPISY_NA_ZAJECIA znz ON zg.ID_ZAJEC = znz.ZAJECIA_GRUPOWE_ID_ZAJEC
WHERE znz.KLIENCI_ID_KLIENTA IS NULL;