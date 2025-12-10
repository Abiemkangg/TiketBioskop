import * as kursiModel from '../models/kursiModel.js';

export const createKursi = async (req, res) => {
  try {
    await kursiModel.tambahKursi(req.body);
    res.status(201).json({ message: 'Kursi added' });
  } catch (e) {
    res.status(500).json({ message: 'Error adding kursi', error: e.message });
  }
};

export const getKursiTersedia = async (req, res) => {
  try {
    const jadwalId = req.params.jadwalId;
    const rows = await kursiModel.getKursiTersediaPerJadwal(jadwalId);
    res.json({ data: rows });
  } catch (e) {
    res.status(500).json({ message: 'Error retrieving available seats', error: e.message });
  }
};
