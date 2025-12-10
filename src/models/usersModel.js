import db from '../config/db.js';

export const getUsers = async () => {
  const [rows] = await db.execute('CALL SP_GET_USER()');
  // result of CALL often inside rows[0]
  return Array.isArray(rows) && Array.isArray(rows[0]) ? rows[0] : rows;
};

export const tambahUser = async ({ username, password, nama_lengkap, role }) => {
  await db.execute('CALL SP_TAMBAH_USER(?,?,?,?)', [username, password, nama_lengkap, role]);
};

export const updateUser = async ({ id, username, password, nama_lengkap, role }) => {
  await db.execute('CALL SP_UPDATE_USER(?,?,?,?,?)', [id, username, password, nama_lengkap, role]);
};

export const hapusUser = async (id) => {
  await db.execute('CALL SP_HAPUS_USER(?)', [id]);
};
