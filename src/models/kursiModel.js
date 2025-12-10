import db from '../config/db.js';

export const tambahKursi = async ({ studio_id, nomor_kursi }) => {
  await db.query('CALL SP_TAMBAH_KURSI(?,?)', [studio_id, nomor_kursi]);
};

export const getKursiTersediaPerJadwal = async (jadwalId) => {
  const [rows] = await db.query('CALL SP_KURSI_TERSEDIA_PER_JADWAL(?)', [jadwalId]);
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};
