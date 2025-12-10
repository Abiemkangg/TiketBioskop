import * as tiketModel from '../models/tiketModel.js';

export const pesanTiket = async (req, res) => {
  try {
    const { jadwal_id, kursi_id, user_id } = req.body;
    await tiketModel.pesanTiket({ jadwal_id, kursi_id, user_id });
    res.status(201).json({ message: 'Tiket berhasil dipesan' });
  } catch (e) {
    res.status(400).json({ message: 'Gagal pesan tiket', error: e.message });
  }
};

export const tampilkanTiket = async (req, res) => {
  try {
    const kode = req.params.kode;
    const data = await tiketModel.tampilkanTiket(kode);
    res.json({ data:data });
  } catch (e) {
    res.status(500).json({ message: 'Error fetching tiket', error: e.message });
  }
};

export const getTiketTerjual = async (req, res) => {
  try {
    console.log("test");
    const rows = await tiketModel.tiketTerjual();
    res.json({ data: rows });
  } catch (e) {
    res.status(500).json({ message: 'Error getting sold tickets', error: e.message });
  }
};

export const tambahTiket = async (req, res) => {
  try {
    console.log("test");
    const {jadwal_id, kursi_id, user_id} = req.body;
   const rows = await tiketModel.tambahTiket(jadwal_id, kursi_id, user_id);
    res.status(201).json({ message: rows });
  } catch (e) {
    res.status(500).json({ message: 'Error adding tiket', error: e.message });
  }
};
