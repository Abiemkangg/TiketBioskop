import express from 'express';
import dotenv from 'dotenv';
import usersRoutes from './src/routes/usersRoutes.js';
import filmRoutes from './src/routes/filmRoutes.js';
import studioRoutes from './src/routes/studioRoutes.js';
import kursiRoutes from './src/routes/kursiRoutes.js';
import jadwalRoutes from './src/routes/jadwalRoutes.js';
import tiketRoutes from './src/routes/tiketRoutes.js';
import pembatalanRoutes from './src/routes/pembatalanRoutes.js';

dotenv.config();

const app = express();
app.use(express.json());

// mount routes
app.use('/api/users', usersRoutes);
app.use('/api/film', filmRoutes);
app.use('/api/studio', studioRoutes);
app.use('/api/kursi', kursiRoutes);
app.use('/api/jadwal', jadwalRoutes);
app.use('/api/tiket', tiketRoutes);
app.use('/api/pembatalan', pembatalanRoutes);

app.use((err, req, res, next) => {
  console.error(err);
  res.status(500).json({ message: 'Internal server error', error: err.message });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Example app listening at http://localhost:${PORT}`));
