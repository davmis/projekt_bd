SELECT SYS_CONTEXT('USERENV', 'SID') AS id_sesji FROM dual;
--sesja A
--scenariusz 1 
--krok 1
UPDATE sprzet SET stan_techniczny = 'Sprawny' WHERE ID_sprzetu = 1;
--krok 3 (po kroku 4 w sesji B wyskakuje błąd ORA-00060)
UPDATE sprzet SET stan_techniczny = 'Wycofany' WHERE ID_sprzetu = 2;
--krok 5 wycofanie
ROLLBACK;
--scenariusz 2
--krok 1
UPDATE rodzaje_karnetow SET cena_regularna = 199.00 WHERE ID_rodzaju_karnetu = 1;
--krok 2
COMMIT;
--krok 3
UPDATE rodzaje_karnetow SET cena_regularna = 180.00 WHERE ID_rodzaju_karnetu = 1;
COMMIT;