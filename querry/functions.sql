CREATE TABLE IF NOT EXISTS tiket_counter (
    id INT AUTO_INCREMENT PRIMARY KEY
);

DELIMITER $$

CREATE FUNCTION FN_GenerateKodeTiket()
RETURNS BIGINT
DETERMINISTIC
BEGIN
    DECLARE newId INT;

    INSERT INTO tiket_counter VALUES ();
    SET newId = LAST_INSERT_ID();

    RETURN newId;
END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION FN_CekKursi(jid INT, kid INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE jumlah INT;

    SELECT COUNT(*) INTO jumlah
    FROM ViewTiket
    WHERE jadwal_id = jid
      AND kursi_id = kid
      AND status = 'active';

    RETURN (jumlah = 0);
END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION FN_KursiSudahDipakai(jid INT, kid INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE jumlah INT;

    SELECT COUNT(*) INTO jumlah
    FROM ViewTiket
    WHERE jadwal_id = jid
      AND kursi_id = kid
      AND status = 'active';

    RETURN jumlah;
END$$

DELIMITER ;

DELIMITER $$

CREATE FUNCTION FN_HitungTiketTerjual(jid INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;

    SELECT COUNT(*) INTO total
    FROM ViewTiket
    WHERE jadwal_id = jid
      AND status = 'active';

    RETURN total;
END$$

DELIMITER ;
