DELIMITER $$

CREATE TRIGGER trg_after_insert_tiket
AFTER INSERT ON tiket
FOR EACH ROW
BEGIN
    INSERT INTO log_aktivitas(user_id, aktivitas, waktu)
    VALUES (NEW.user_id, 'Memesan tiket', NOW());
END$$

DELIMITER ;


DELIMITER $$

CREATE TRIGGER trg_after_cancel_tiket
AFTER UPDATE ON tiket
FOR EACH ROW
BEGIN
    IF NEW.status = 'cancelled' AND OLD.status <> 'cancelled' THEN
        INSERT INTO log_aktivitas(user_id, aktivitas, waktu)
        VALUES (NEW.user_id, 'Membatalkan tiket', NOW());
    END IF;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_set_waktu_pesan
BEFORE INSERT ON tiket
FOR EACH ROW
BEGIN
    SET NEW.waktu_pesan = NOW();
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_set_waktu_batal
BEFORE INSERT ON pembatalan_tiket
FOR EACH ROW
BEGIN
    SET NEW.waktu_batal = NOW();
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_prevent_double_booking
BEFORE INSERT ON tiket
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM tiket
        WHERE jadwal_id = NEW.jadwal_id
          AND kursi_id = NEW.kursi_id
          AND status = 'active'
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Kursi sudah dipesan!';
    END IF;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_delete_jadwal
BEFORE DELETE ON jadwal
FOR EACH ROW
BEGIN
    DELETE FROM tiket WHERE jadwal_id = OLD.jadwal_id;
    DELETE FROM pembatalan_tiket WHERE tiket_id IN (
        SELECT tiket_id FROM tiket WHERE jadwal_id = OLD.jadwal_id
    );
END$$

DELIMITER ;
