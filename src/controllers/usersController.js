import * as usersModel from '../models/usersModel.js';

export const getAllUsers = async (req, res) => {
  try {
    const users = await usersModel.getUsers();
    res.json({ data: users });
  } catch (error) {
    console.error('MODEL ERROR:', error);
    res.status(500).json({ message: 'Error retrieving users', error: error.message });
  }
};

export const createUser = async (req, res) => {
  try {
    await usersModel.tambahUser(req.body);
    res.status(201).json({ message: 'User created' });
  } catch (err) {
    res.status(500).json({ message: 'Failed to create user', error: err.message });
  }
};

export const putUpdateUser = async (req, res) => {
  try {
    const id = req.params.id;
    await usersModel.updateUser({ id, ...req.body });
    res.json({ message: 'User updated' });
  } catch (err) {
    res.status(500).json({ message: 'Failed to update user', error: err.message });
  }
};

export const deleteUser = async (req, res) => {
  try {
    const id = req.params.id;
    await usersModel.hapusUser(id);
    res.json({ message: 'User deleted' });
  } catch (err) {
    res.status(500).json({ message: 'Failed to delete user', error: err.message });
  }
};
