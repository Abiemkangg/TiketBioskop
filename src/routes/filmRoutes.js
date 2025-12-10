import express from 'express';
import { getAllFilms, createFilm } from '../controllers/filmController.js';
const r = express.Router();
r.get('/', getAllFilms);
r.post('/', createFilm);
export default r;
