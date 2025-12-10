import express from 'express';
import { getAllUsers, createUser, putUpdateUser, deleteUser } from '../controllers/usersController.js';

const router = express.Router();

router.get('/', getAllUsers);
router.post('/', createUser);
router.put('/:id', putUpdateUser);
router.delete('/:id', deleteUser);

export default router;
