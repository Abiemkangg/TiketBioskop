import * as jadwalModel from '../models/jadwalModel.js';

export const getJadwal = async (req, res) => {
  try {
    const rows = await jadwalModel.getJadwal();
    res.json({ data: rows });
  } catch (e) {
    res.status(500).json({ message: 'Error retrieving jadwal', error: e.message });
  }
};

export const createJadwal = async (req, res) => {
  try {
    await jadwalModel.tambahJadwal(req.body);
    res.status(201).json({ message: 'Jadwal added' });
  } catch (e) {
    res.status(500).json({ message: 'Error adding jadwal', error: e.message });
  }
};
