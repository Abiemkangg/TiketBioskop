import db from '../config/db.js';

export const pesanTiket = async ({ jadwal_id, kursi_id, user_id }) => {
  // SP_PESAN_TIKET handles transaction and validation
  await db.query('CALL SP_PESAN_TIKET(?,?,?)', [jadwal_id, kursi_id, user_id]);
};

export const tampilkanTiket = async (kode) => {
  const [rows] = await db.query('CALL SP_TAMPILKAN_TIKET(?)', [kode]);
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};

export const tiketTerjual = async () => {
  const [rows] = await db.query('CALL SP_TIKET_TERJUAL()');
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};

export const tambahTiket = async (jadwal_id, kursi_id, user_id ) => {
    const [rows] = await db.query('CALL SP_TAMBAH_TIKET(?,?,?)',
        [jadwal_id, kursi_id, user_id]);
    return rows;
};