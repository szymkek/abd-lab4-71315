-- Przelew 200 zł od Anny do Jana
BEGIN;
    UPDATE konta SET saldo = saldo - 200.00 WHERE wlasciciel = 'Anna';
    UPDATE konta SET saldo = saldo + 200.00 WHERE wlasciciel = 'Jan';
COMMIT;

-- Transakcja z punktem zapisu
BEGIN;
    UPDATE konta SET saldo = saldo + 100.00 WHERE wlasciciel = 'Anna';
    SAVEPOINT przed_pomylka;
    UPDATE konta SET saldo = saldo - 500.00 WHERE wlasciciel = 'Anna';
    ROLLBACK TO SAVEPOINT przed_pomylka;
    UPDATE konta SET saldo = saldo - 50.00 WHERE wlasciciel = 'Anna';
COMMIT;
