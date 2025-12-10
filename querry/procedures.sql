DELIMITER $$

CREATE PROCEDURE SP_TAMBAH_USER(
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(255),
    IN p_nama VARCHAR(100),
    IN p_role VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal tambah user';
    END;

    START TRANSACTION;

    INSERT INTO users(username, password, nama_lengkap, role)
    VALUES(p_username, p_password, p_nama, p_role);

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_UPDATE_USER(
    IN p_id INT,
    IN p_username VARCHAR(50),
    IN p_password VARCHAR(255),
    IN p_nama VARCHAR(100),
    IN p_role VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal update user';
    END;

    START TRANSACTION;

    UPDATE users
    SET username = p_username,
        password = p_password,
        nama_lengkap = p_nama,
        role = p_role
    WHERE user_id = p_id;

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_HAPUS_USER(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal hapus user';
    END;

    START TRANSACTION;

    DELETE FROM users WHERE user_id = p_id;

    COMMIT;
END$$

DELIMITER ;


DELIMITER $$
CREATE PROCEDURE SP_GET_USER()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
    END;
		START TRANSACTION;
SELECT * FROM ViewUsers;
    

    COMMIT;
END$$
DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_TAMBAH_FILM(
    IN p_judul VARCHAR(100),
    IN p_genre VARCHAR(50),
    IN p_durasi INT,
    IN p_deskripsi TEXT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal tambah film';
    END;

    START TRANSACTION;

    INSERT INTO film(judul_film, genre, durasi, deskripsi)
    VALUES(p_judul, p_genre, p_durasi, p_deskripsi);

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_UPDATE_FILM(
    IN p_id INT,
    IN p_judul VARCHAR(100),
    IN p_genre VARCHAR(50),
    IN p_durasi INT,
    IN p_deskripsi TEXT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal update film';
    END;

    START TRANSACTION;

    UPDATE film
    SET judul_film = p_judul,
        genre = p_genre,
        durasi = p_durasi,
        deskripsi = p_deskripsi
    WHERE film_id = p_id;

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_HAPUS_FILM(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal hapus film';
    END;

    START TRANSACTION;

    DELETE FROM film WHERE film_id = p_id;

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$
CREATE PROCEDURE SP_GET_FILM()
BEGIN
    SELECT * FROM ViewFilm;
END;
DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_TAMBAH_STUDIO(
    IN p_nama VARCHAR(50),
    IN p_kapasitas INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal tambah studio';
    END;

    START TRANSACTION;

    INSERT INTO studio(nama_studio, kapasitas)
    VALUES(p_nama, p_kapasitas);

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_UPDATE_STUDIO(
    IN p_id INT,
    IN p_nama VARCHAR(50),
    IN p_kapasitas INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal update studio';
    END;

    START TRANSACTION;

    UPDATE studio
    SET nama_studio = p_nama,
        kapasitas = p_kapasitas
    WHERE studio_id = p_id;

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$
CREATE PROCEDURE SP_GET_STUDIO()
BEGIN
    SELECT * FROM ViewStudio;
END;
DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_TAMBAH_KURSI(
    IN p_studio INT,
    IN p_nomor VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal tambah kursi';
    END;

    START TRANSACTION;

    INSERT INTO kursi(studio_id, nomor_kursi) VALUES(p_studio, p_nomor);

    COMMIT;
END$$

DELIMITER ;

DROP PROCEDURE IF EXISTS SP_TAMBAH_KURSI;

DELIMITER $$
CREATE PROCEDURE SP_KURSI_TERSEDIA_PER_JADWAL(IN p_jadwal INT)
BEGIN
    SELECT *
    FROM ViewKursi k
    WHERE FN_KursiSudahDipakai(p_jadwal, k.kursi_id) = 0;
END;
DELIMITER ;
DROP PROCEDURE IF EXISTS SP_TAMBAH_JADWAL;
DELIMITER $$

CREATE PROCEDURE SP_TAMBAH_JADWAL(
    IN p_film INT,
    IN p_studio INT,
    IN p_tanggal DATE,
    IN p_jam TIME
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal tambah jadwal';
    END;

    START TRANSACTION;

    INSERT INTO jadwal(film_id, studio_id, tanggal, jam_mulai)
    VALUES(p_film, p_studio, p_tanggal, p_jam);

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_UPDATE_JADWAL(
    IN p_id INT,
    IN p_film INT,
    IN p_studio INT,
    IN p_tanggal DATE,
    IN p_jam TIME
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal update jadwal';
    END;

    START TRANSACTION;

    UPDATE jadwal
    SET film_id = p_film,
        studio_id = p_studio,
        tanggal = p_tanggal,
        jam_mulai = p_jam
    WHERE jadwal_id = p_id;

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_HAPUS_JADWAL(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal hapus jadwal';
    END;

    START TRANSACTION;

    DELETE FROM jadwal WHERE jadwal_id = p_id;

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$
CREATE PROCEDURE SP_GET_JADWAL_FILM()
BEGIN
    SELECT * FROM ViewJadwal;
END;
DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_PESAN_TIKET(
    IN p_jadwal INT,
    IN p_kursi INT,
    IN p_user INT
)
BEGIN
    DECLARE kode BIGINT;
    DECLARE kursiKosong BOOLEAN;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal memesan tiket';
    END;

    START TRANSACTION;

    SET kursiKosong = FN_CekKursi(p_jadwal, p_kursi);

    IF kursiKosong = 0 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Kursi sudah dipesan!';
    END IF;

    SET kode = FN_GenerateKodeTiket();

    INSERT INTO tiket(kode_tiket, jadwal_id, kursi_id, user_id, status)
    VALUES(kode, p_jadwal, p_kursi, p_user, 'active');

    COMMIT;
END$$

DELIMITER ;

DELIMITER $$
CREATE PROCEDURE SP_TAMPILKAN_TIKET(IN p_kode BIGINT)
BEGIN
    SELECT * FROM ViewTiket WHERE kode_tiket = p_kode;
END;
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE SP_TIKET_TERJUAL()
BEGIN
    SELECT
        j.jadwal_id,
        f.judul_film,
        FN_HitungTiketTerjual(j.jadwal_id) AS total_terjual
    FROM ViewJadwal j
    JOIN ViewFilm f ON f.film_id = j.film_id;
END;
DELIMITER ;

DELIMITER $$

CREATE PROCEDURE SP_BATALKAN_TIKET(
    IN p_tiket INT,
    IN p_user INT,
    IN p_alasan TEXT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Gagal batal tiket';
    END;

    START TRANSACTION;

    UPDATE tiket SET status = 'cancelled' WHERE tiket_id = p_tiket;

    INSERT INTO pembatalan_tiket(tiket_id, user_id, alasan)
    VALUES(p_tiket, p_user, p_alasan);

    COMMIT;
END$$

DELIMITER ;








