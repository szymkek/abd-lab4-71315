CREATE OR REPLACE FUNCTION zapisz_historie()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO historia (kto, stare_saldo, nowe_saldo)
    VALUES (OLD.wlasciciel, OLD.saldo, NEW.saldo);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_historia_salda
AFTER UPDATE ON konta
FOR EACH ROW
EXECUTE FUNCTION zapisz_historie();
