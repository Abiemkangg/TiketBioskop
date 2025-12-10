import db from '../config/db.js';

export const getJadwal = async () => {
  const [rows] = await db.query('CALL SP_GET_JADWAL_FILM()');
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};

export const tambahJadwal = async ({ film_id, studio_id, tanggal, jam }) => {
  await db.query('CALL SP_TAMBAH_JADWAL(?,?,?,?)', [film_id, studio_id, tanggal, jam]);
};

export const updateJadwal = async ({ id, film_id, studio_id, tanggal, jam }) => {
  await db.query('CALL SP_UPDATE_JADWAL(?,?,?,?,?)', [id, film_id, studio_id, tanggal, jam]);
};

export const hapusJadwal = async (id) => {
  await db.query('CALL SP_HAPUS_JADWAL(?)', [id]);
};
