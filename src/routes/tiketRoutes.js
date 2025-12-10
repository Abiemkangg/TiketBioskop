import express from 'express';
import { pesanTiket, tampilkanTiket, getTiketTerjual, tambahTiket} from '../controllers/tiketController.js';
const r = express.Router();
r.post('/pesan', pesanTiket);
r.get('/:kode', tampilkanTiket);
r.get('/reports/terjual', getTiketTerjual);
r.post('/tambahTiket', tambahTiket);
export default r;
