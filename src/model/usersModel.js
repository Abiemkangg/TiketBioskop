import db from '../config/db.js';

const getUsers = async() => {
    try {
    const [rows] = await db.query("SELECT * FROM users");
    return rows;
} catch (err) {
    console.error("MODEL ERROR:", err);
    throw err;
}

}

export default {
    getUsers
};