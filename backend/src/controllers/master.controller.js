const pool = require("../config/db");

async function getKategori(req, res) {
  try {
    const [rows] = await pool.query(
      "SELECT id_kategori, nama_kategori, keterangan FROM kategori_fasilitas ORDER BY id_kategori ASC",
    );
    return res.json({ status: "ok", data: rows });
  } catch (err) {
    return res.status(500).json({ status: "error", message: err.message });
  }
}

async function getLokasi(req, res) {
  try {
    const [rows] = await pool.query(
      "SELECT id_lokasi, nama_gedung, lantai, nama_ruangan FROM lokasi_kampus ORDER BY nama_gedung ASC, lantai ASC, nama_ruangan ASC",
    );
    return res.json({ status: "ok", data: rows });
  } catch (err) {
    return res.status(500).json({ status: "error", message: err.message });
  }
}

module.exports = { getKategori, getLokasi };
