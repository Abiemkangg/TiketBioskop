import * as pembatalanModel from '../models/pembatalanModel.js';

export const batalkanTiket = async (req, res) => {
  try {
    const { tiket_id, user_id, alasan } = req.body;
    await pembatalanModel.batalkanTiket({ tiket_id, user_id, alasan });
    res.json({ message: 'Tiket dibatalkan' });
  } catch (e) {
    res.status(500).json({ message: 'Error cancelling ticket', error: e.message });
  }
};
