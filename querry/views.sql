CREATE OR REPLACE VIEW ViewUsers AS
SELECT 
    user_id,
    username,
    password,
    nama_lengkap,
    role
FROM users;

CREATE OR REPLACE VIEW ViewFilm AS
SELECT
    film_id,
    judul_film,
    genre,
    durasi,
    sutradara
FROM film;

select * from ViewFilm;

CREATE OR REPLACE VIEW ViewStudio AS
SELECT
    studio_id,
    nama_studio,
    kapasitas
FROM studio;

CREATE OR REPLACE VIEW ViewKursi AS
SELECT
    kursi_id,
    studio_id,
    nomor_kursi
FROM kursi;

CREATE OR REPLACE VIEW ViewJadwal AS
SELECT
    jadwal_id,
    film_id,
    studio_id,
    tanggal,
    jam_mulai
FROM jadwal;

CREATE OR REPLACE VIEW ViewTiket AS
SELECT
    tiket_id,
    kode_tiket,
    jadwal_id,
    kursi_id,
    user_id,
    status,
    waktu_pesan
FROM tiket;

CREATE OR REPLACE VIEW ViewPembatalan AS
SELECT
    pembatalan_id,
    tiket_id,
    user_id,
    alasan,
    waktu_batal
FROM pembatalan_tiket;
