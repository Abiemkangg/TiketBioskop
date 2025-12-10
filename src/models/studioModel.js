import db from '../config/db.js';

export const getStudios = async () => {
  const [rows] = await db.query('CALL SP_GET_STUDIO()');
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};

export const tambahStudio = async ({ nama, kapasitas }) => {
  await db.query('CALL SP_TAMBAH_STUDIO(?,?)', [nama, kapasitas]);
};

export const updateStudio = async ({ id, nama, kapasitas }) => {
  await db.query('CALL SP_UPDATE_STUDIO(?,?,?)', [id, nama, kapasitas]);
};
