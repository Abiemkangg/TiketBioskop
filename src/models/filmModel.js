import db from '../config/db.js';

export const getFilms = async () => {
  const [rows] = await db.execute('CALL SP_GET_FILM()');
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};

export const tambahFilm = async ({ judul, genre, durasi, sutradara }) => {
  await db.execute('CALL SP_TAMBAH_FILM(?,?,?,?)', [judul, genre, durasi, sutradara]);
};

export const updateFilm = async ({ id, judul, genre, durasi, deskripsi }) => {
  await db.execute('CALL SP_UPDATE_FILM(?,?,?,?,?)', [id, judul, genre, durasi, deskripsi]);
};

export const hapusFilm = async (id) => {
  await db.execute('CALL SP_HAPUS_FILM(?)', [id]);
};
