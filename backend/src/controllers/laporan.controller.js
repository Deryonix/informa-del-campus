const pool = require("../config/db");
const { buildRingkasanTindakan } = require("../services/ai_triage.service");

// GET /api/laporan/saya (Mahasiswa)
async function getMyLaporan(req, res) {
  try {
    const { status } = req.query;
    const conditions = ["l.id_user = ?"];
    const params = [req.user.id_user];

    if (status && ["Dilaporkan", "Diproses", "Selesai"].includes(status)) {
      conditions.push("l.status_laporan = ?");
      params.push(status);
    }

    const [rows] = await pool.query(
      `SELECT l.*, k.nama_kategori, lo.nama_gedung, lo.lantai, lo.nama_ruangan,
              u.nama_lengkap AS nama_pelapor, u.nim AS nim_pelapor
       FROM laporan_kerusakan l
       JOIN kategori_fasilitas k ON l.id_kategori = k.id_kategori
       JOIN lokasi_kampus lo ON l.id_lokasi = lo.id_lokasi
       JOIN users u ON l.id_user = u.id_user
       WHERE ${conditions.join(" AND ")}
       ORDER BY l.created_at DESC`,
      params,
    );

    return res.json({ status: "ok", data: rows });
  } catch (err) {
    return res.status(500).json({ status: "error", message: err.message });
  }
}

// GET /api/laporan/:id (Detail bersama - Mahasiswa hanya bisa lihat miliknya)
async function getLaporanDetail(req, res) {
  try {
    const idLaporan = req.params.id;
    const [rows] = await pool.query(
      `SELECT l.*, k.nama_kategori, lo.nama_gedung, lo.lantai, lo.nama_ruangan,
              u.nama_lengkap AS nama_pelapor, u.nim AS nim_pelapor,
              u.prodi AS prodi_pelapor, u.fakultas AS fakultas_pelapor,
              u.email AS email_pelapor
       FROM laporan_kerusakan l
       JOIN kategori_fasilitas k ON l.id_kategori = k.id_kategori
       JOIN lokasi_kampus lo ON l.id_lokasi = lo.id_lokasi
       JOIN users u ON l.id_user = u.id_user
       WHERE l.id_laporan = ? LIMIT 1`,
      [idLaporan],
    );

    if (rows.length === 0) {
      return res
        .status(404)
        .json({ status: "error", message: "Laporan tidak ditemukan." });
    }

    const laporan = rows[0];
    if (
      req.user.nama_role === "Mahasiswa" &&
      laporan.id_user !== req.user.id_user
    ) {
      return res.status(403).json({
        status: "error",
        message: "Kamu tidak memiliki akses ke laporan ini.",
      });
    }

    const [riwayat] = await pool.query(
      `SELECT r.*, a.nama_lengkap AS nama_admin
       FROM riwayat_penanganan r
       JOIN users a ON r.id_admin = a.id_user
       WHERE r.id_laporan = ?
       ORDER BY r.waktu_update ASC, r.id_riwayat ASC`,
      [idLaporan],
    );

    return res.json({
      status: "ok",
      data: {
        ...laporan,
        ringkasan_tindakan: buildRingkasanTindakan({
          tingkat_urgensi: laporan.tingkat_urgensi,
          rekomendasi_divisi: laporan.rekomendasi_divisi || "Teknisi Umum",
          judul_laporan: laporan.judul_laporan,
          deskripsi: laporan.deskripsi,
        }),
        riwayat_penanganan: riwayat,
      },
    });
  } catch (err) {
    return res.status(500).json({ status: "error", message: err.message });
  }
}

module.exports = {
  getMyLaporan,
  getLaporanDetail,
};