import express from 'express';
import { createKursi, getKursiTersedia } from '../controllers/kursiController.js';
const r = express.Router();
r.post('/', createKursi);
r.get('/tersedia/:jadwalId', getKursiTersedia);
export default r;
