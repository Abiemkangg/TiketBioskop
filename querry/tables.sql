CREATE TABLE film (
    film_id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(100) NOT NULL
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    nama_lengkap VARCHAR(100),
    role ENUM('admin', 'kasir', 'manager') NOT NULL
);

CREATE TABLE film (
    film_id INT AUTO_INCREMENT PRIMARY KEY,
    judul_film VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    durasi INT, -- menit
    deskripsi TEXT
);

CREATE TABLE studio (
    studio_id INT AUTO_INCREMENT PRIMARY KEY,
    nama_studio VARCHAR(50) NOT NULL,
    kapasitas INT NOT NULL
);

CREATE TABLE kursi (
    kursi_id INT AUTO_INCREMENT PRIMARY KEY,
    studio_id INT NOT NULL,
    nomor_kursi VARCHAR(10) NOT NULL,

    FOREIGN KEY (studio_id) REFERENCES studio(studio_id)
);

CREATE TABLE jadwal (
    jadwal_id INT AUTO_INCREMENT PRIMARY KEY,
    film_id INT NOT NULL,
    studio_id INT NOT NULL,
    tanggal DATE NOT NULL,
    jam_mulai TIME NOT NULL,

    FOREIGN KEY (film_id) REFERENCES film(film_id),
    FOREIGN KEY (studio_id) REFERENCES studio(studio_id)
);

CREATE TABLE tiket (
    tiket_id INT AUTO_INCREMENT PRIMARY KEY,
    kode_tiket VARCHAR(20) UNIQUE NOT NULL,
    jadwal_id INT NOT NULL,
    kursi_id INT NOT NULL,
    user_id INT NOT NULL,
    waktu_pesan DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'cancelled') DEFAULT 'active',

    FOREIGN KEY (jadwal_id) REFERENCES jadwal(jadwal_id),
    FOREIGN KEY (kursi_id) REFERENCES kursi(kursi_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE pembatalan_tiket (
    pembatalan_id INT AUTO_INCREMENT PRIMARY KEY,
    tiket_id INT NOT NULL,
    user_id INT NOT NULL,
    alasan TEXT,
    waktu_batal DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (tiket_id) REFERENCES tiket(tiket_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
