import db from '../config/db.js';

export const batalkanTiket = async ({ tiket_id, user_id, alasan }) => {
  await db.query('CALL SP_BATALKAN_TIKET(?,?,?)', [tiket_id, user_id, alasan]);
};
