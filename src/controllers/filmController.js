import * as filmModel from '../models/filmModel.js';

export const getAllFilms = async (req, res) => {
  try {
    const rows = await filmModel.getFilms();
    res.json({ data: rows });
  } catch (e) {
    res.status(500).json({ message: 'Error retrieving films', error: e.message });
  }
};

export const createFilm = async (req, res) => {
  try {
    await filmModel.tambahFilm(req.body);
    res.status(201).json({ message: 'Film added',
      data : req.body });
  } catch (e) {
    res.status(500).json({ message: 'Error adding film', error: e.message });
  }
};

// update & delete similar to users
