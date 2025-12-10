import usersModel from '../model/usersModel.js';

const getAllUsers = async(req, res) => {
    try {
        const [users] = await usersModel.getUsers();
        res.json({
            data: users
        });
    } catch (error) {
        res.status(500).json({
            message: 'Error retrieving users',
            error: error.message
        });
    }
}

export default {
    getAllUsers
};