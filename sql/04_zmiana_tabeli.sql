SET lock_timeout = '8s';
ALTER TABLE konta ADD COLUMN saldo_nowe NUMERIC(14, 2);
UPDATE konta SET saldo_nowe = saldo;
