CREATE DATABASE TiketBioskopDB;
DROP DATABASE TiketBioskopDB;
use TiketBioskopDB;


select * from users;

DROP TABLE film;

CREATE TABLE film (
    film_id INT AUTO_INCREMENT PRIMARY KEY,
    judul_film VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    durasi INT,
    sutradara VARCHAR(100)
);


INSERT INTO film (judul_film, genre, durasi, sutradara) VALUES
('Avengers: Endgame', 'Action', 180, 'Russo Brothers'),
('Toy Story 4', 'Animation', 100, 'Josh Cooley'),
('Interstellar', 'Sci-Fi', 165, 'Christopher Nolan'),
('The Conjuring 3', 'Horror', 110, 'Michael Chaves'),
('Fast & Furious 9', 'Action', 145, 'Justin Lin'),
('Frozen 2', 'Animation', 103, 'Jennifer Lee'),
('Inception', 'Sci-Fi', 148, 'Christopher Nolan'),
('Joker', 'Drama', 122, 'Todd Phillips'),
('Spider-Man: No Way Home', 'Action', 148, 'Jon Watts'),
('The Nun', 'Horror', 96, 'Corin Hardy');


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100),
    role ENUM('admin', 'kasir', 'manager') NOT NULL
);

INSERT INTO users (username, password, nama_lengkap, role) VALUES
('admin', 'admin122', 'Administrator', 'admin'),
('kasir7', '123456', 'Raka Randika', 'kasir'),
('kasir3', '12345', 'Siti Rahma', 'kasir'),
('budi1', 'budi123', 'Budi Santoso1', 'kasir'),
('andi1', 'andi123', 'Andi Wijaya2', 'admin'),
('abiem', 'abim12', 'Abiem Akmal Fadhil', 'manager');


CREATE TABLE film (
    film_id INT AUTO_INCREMENT PRIMARY KEY,
    judul_film VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    durasi INT,
    sutradara VARCHAR(100)
);

INSERT INTO film (judul_film, genre, durasi, sutradara) VALUES
('Avengers: Endgame', 'Action', 180, 'Russo Brothers'),
('Toy Story 4', 'Animation', 100, 'Josh Cooley'),
('Interstellar', 'Sci-Fi', 165, 'Christopher Nolan'),
('The Conjuring 3', 'Horror', 110, 'Michael Chaves');

CREATE TABLE studio (
    studio_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_studio VARCHAR(50) NOT NULL,
    kapasitas INT NOT NULL
);

INSERT INTO studio (nama_studio, kapasitas) VALUES
('Studio 1', 50),
('Studio 2', 75),
('Studio 3', 100);

CREATE TABLE kursi (
    kursi_id INT AUTO_INCREMENT PRIMARY KEY,
    studio_id INT NOT NULL,
    nomor_kursi VARCHAR(10) NOT NULL,

    FOREIGN KEY (studio_id) REFERENCES studio(studio_id)
);

INSERT INTO kursi (studio_id, nomor_kursi) VALUES
(1, 'A1'), (1, 'A2'), (1, 'A3'), (1, 'A4'), (1, 'A5'),
(1, 'A6'), (1, 'A7'), (1, 'A8'), (1, 'A9'), (1, 'A10');


CREATE TABLE jadwal (
    jadwal_id INT AUTO_INCREMENT PRIMARY KEY,
    film_id INT NOT NULL,
    studio_id INT NOT NULL,
    tanggal DATE NOT NULL,
    jam_mulai TIME NOT NULL,

    FOREIGN KEY (film_id) REFERENCES film(film_id),
    FOREIGN KEY (studio_id) REFERENCES studio(studio_id)
);

INSERT INTO jadwal (film_id, studio_id, tanggal, jam_mulai) VALUES
(1, 1, '2025-12-25', '19:00:00'),
(2, 2, '2025-12-25', '14:00:00'),
(3, 3, '2025-12-26', '20:00:00');

DROP TABLE tiket;

CREATE TABLE tiket (
    tiket_id INT AUTO_INCREMENT PRIMARY KEY,
    kode_tiket VARCHAR(20) UNIQUE,
    jadwal_id INT NOT NULL,
    kursi_id INT NOT NULL,
    user_id INT NOT NULL,
    waktu_pesan DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'cancelled') DEFAULT 'active',

    FOREIGN KEY (jadwal_id) REFERENCES jadwal(jadwal_id),
    FOREIGN KEY (kursi_id) REFERENCES kursi(kursi_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO tiket (jadwal_id,kursi_id, user_id, status) VALUES
(1, 1, 2, 'active'),
(1, 2, 2, 'active'),
(2, 3, 3, 'active'),
(2, 4, 2, 'active'),
(3, 5, 2, 'active');

select * from tiket;


CREATE TABLE pembatalan_tiket (
    pembatalan_id INT AUTO_INCREMENT PRIMARY KEY,
    tiket_id INT NOT NULL,
    user_id INT NOT NULL,
    alasan TEXT,
    waktu_batal DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (tiket_id) REFERENCES tiket(tiket_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO pembatalan_tiket (tiket_id, user_id, alasan) VALUES
(2, 2, 'Pengguna membatalkan pesanan karena perubahan jadwal'),
(4, 3, 'Tiket dibatalkan oleh kasir atas permintaan pelanggan'),
(5, 2, 'Pembatalan otomatis karena pembayaran terlambat');