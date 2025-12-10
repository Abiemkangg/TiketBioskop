import * as studioModel from '../models/studioModel.js';

export const getAllStudios = async (req, res) => {
  try {
    const rows = await studioModel.getStudios();
    res.json({ data: rows });
  } catch (e) {
    res.status(500).json({ message: 'Error retrieving studios', error: e.message });
  }
};

export const createStudio = async (req, res) => {
  try {
    await studioModel.tambahStudio(req.body);
    res.status(201).json({ message: 'Studio added' });
  } catch (e) {
    res.status(500).json({ message: 'Error adding studio', error: e.message });
  }
};
