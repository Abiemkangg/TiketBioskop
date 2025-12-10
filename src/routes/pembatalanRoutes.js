import express from 'express';
import { batalkanTiket } from '../controllers/pembatalanController.js';
const r = express.Router();
r.post('/', batalkanTiket);
export default r;
