SELECT SYS_CONTEXT('USERENV', 'SID') AS id_sesji FROM dual;
--sesja B
--scenariusz 1
--krok 2
UPDATE sprzet SET stan_techniczny = 'W serwisie' WHERE ID_sprzetu = 2;
--krok 4
UPDATE sprzet SET stan_techniczny = 'Wycofany' WHERE ID_sprzetu = 1;
--krok 5 wycofanie
ROLLBACK;
--scenariusz 2
--krok 2 
SELECT ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna
FROM rodzaje_karnetow
WHERE ID_rodzaju_karnetu = 1;
--krok 4
SELECT ID_rodzaju_karnetu, nazwa_karnetu, cena_regularna
FROM rodzaje_karnetow
WHERE ID_rodzaju_karnetu = 1;
ROLLBACK;