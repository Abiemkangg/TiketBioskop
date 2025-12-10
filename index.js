import express from 'express';
import usersRoutes from './src/routes/usersRoutes.js';
const app = express();
const port = 3000;
app.use(express.json());

app.use('/api/users',usersRoutes);
app.listen(port, () => {
  console.log(`Example app listening at http://localhost:${port}`);
});