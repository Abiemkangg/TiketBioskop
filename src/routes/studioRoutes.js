import express from 'express';
import { getAllStudios, createStudio } from '../controllers/studioController.js';
const r = express.Router();
r.get('/', getAllStudios);
r.post('/', createStudio);
export default r;
