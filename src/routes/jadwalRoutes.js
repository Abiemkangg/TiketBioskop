import express from 'express';
import { getJadwal, createJadwal } from '../controllers/jadwalController.js';
const r = express.Router();
r.get('/', getJadwal);
r.post('/', createJadwal);
export default r;
