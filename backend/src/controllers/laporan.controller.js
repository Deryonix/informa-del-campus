const fs = require("fs");
const pool = require("../config/db");
const { buildRingkasanTindakan } = require("../services/ai_triage.service");

function removeUploadedFile(file) {
  if (file && file.path && fs.existsSync(file.path)) {
    fs.unlink(file.path, () => {});
  }
}

// GET /api/admin/laporan (Admin) (deri)
async function getAdminLaporan(req, res) {
  try {
    const { status, urgensi, search } = req.query;
    const conditions = [];
    const params = [];

    if (status && ["Dilaporkan", "Diproses", "Selesai"].includes(status)) {
      conditions.push("l.status_laporan = ?");
      params.push(status);
    }

    if (urgensi && ["Rendah", "Sedang", "Tinggi"].includes(urgensi)) {
      conditions.push("l.tingkat_urgensi = ?");
      params.push(urgensi);
    }

    if (search && String(search).trim() !== "") {
      const kw = `%${String(search).trim()}%`;
      conditions.push(
        "(l.judul_laporan LIKE ? OR l.kode_tiket LIKE ? OR u.nama_lengkap LIKE ?)",
      );
      params.push(kw, kw, kw);
    }

    const whereClause =
      conditions.length > 0 ? `WHERE ${conditions.join(" AND ")}` : "";

    const [rows] = await pool.query(
      `SELECT l.*, k.nama_kategori, lo.nama_gedung, lo.lantai, lo.nama_ruangan,
              u.nama_lengkap AS nama_pelapor, u.nim AS nim_pelapor
       FROM laporan_kerusakan l
       JOIN kategori_fasilitas k ON l.id_kategori = k.id_kategori
       JOIN lokasi_kampus lo ON l.id_lokasi = lo.id_lokasi
       JOIN users u ON l.id_user = u.id_user
       ${whereClause}
       ORDER BY FIELD(l.tingkat_urgensi, 'Tinggi', 'Sedang', 'Rendah'),
                l.skor_urgensi DESC,
                l.created_at DESC`,
      params,
    );

    return res.json({ status: "ok", data: rows });
  } catch (err) {
    return res.status(500).json({ status: "error", message: err.message });
  }
}

// GET /api/admin/laporan/:id (Admin)(deri)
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

// PATCH /api/admin/laporan/:id/status (Admin) (deri)
async function updateStatusLaporan(req, res) {
  const idLaporan = req.params.id;
  const { status_baru, catatan_admin } = req.body || {};

  if (!["Diproses", "Selesai"].includes(status_baru)) {
    removeUploadedFile(req.file);
    return res.status(400).json({
      status: "error",
      message: "status_baru harus bernilai 'Diproses' atau 'Selesai'.",
    });
  }

  let conn;
  try {
    conn = await pool.getConnection();
    await conn.beginTransaction();

    const [rows] = await conn.query(
      "SELECT id_laporan, status_laporan FROM laporan_kerusakan WHERE id_laporan = ? FOR UPDATE",
      [idLaporan],
    );
    if (rows.length === 0) {
      await conn.rollback();
      removeUploadedFile(req.file);
      return res
        .status(404)
        .json({ status: "error", message: "Laporan tidak ditemukan." });
    }

    const statusSebelumnya = rows[0].status_laporan;
    const transisiValid =
      (statusSebelumnya === "Dilaporkan" && status_baru === "Diproses") ||
      (statusSebelumnya === "Diproses" && status_baru === "Selesai");

    if (!transisiValid) {
      await conn.rollback();
      removeUploadedFile(req.file);
      return res.status(400).json({
        status: "error",
        message: `Transisi status tidak valid: '${statusSebelumnya}' ke '${status_baru}'. Urutan harus Dilaporkan -> Diproses -> Selesai.`,
      });
    }

    const catatanFinal = String(catatan_admin || "").trim();
    if (status_baru === "Selesai" && !catatanFinal) {
      await conn.rollback();
      removeUploadedFile(req.file);
      return res.status(400).json({
        status: "error",
        message: "Catatan perbaikan wajib diisi saat menyelesaikan laporan.",
      });
    }

    if (status_baru === "Selesai" && !req.file) {
      await conn.rollback();
      return res.status(400).json({
        status: "error",
        message:
          "Foto bukti perbaikan wajib dilampirkan saat menyelesaikan laporan (field: foto_perbaikan).",
      });
    }

    const catatanSimpan =
      catatanFinal ||
      "Laporan diverifikasi dan mulai ditindaklanjuti oleh tim teknisi.";
    const fotoPerbaikan = req.file ? `/uploads/${req.file.filename}` : null;

    await conn.query(
      "UPDATE laporan_kerusakan SET status_laporan = ? WHERE id_laporan = ?",
      [status_baru, idLaporan],
    );

    await conn.query(
      `INSERT INTO riwayat_penanganan
       (id_laporan, id_admin, status_sebelumnya, status_baru, catatan_admin, foto_perbaikan)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [
        idLaporan,
        req.user.id_user,
        statusSebelumnya,
        status_baru,
        catatanSimpan,
        fotoPerbaikan,
      ],
    );

    await conn.commit();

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
      message: `Status laporan diperbarui menjadi '${status_baru}'.`,
      data: {
        id_laporan: Number(idLaporan),
        status_sebelumnya: statusSebelumnya,
        status_laporan: status_baru,
        riwayat_penanganan: riwayat,
      },
    });
  } catch (err) {
    if (conn) await conn.rollback();
    removeUploadedFile(req.file);
    return res.status(500).json({ status: "error", message: err.message });
  } finally {
    if (conn) conn.release();
  }
}

module.exports = {
  getAdminLaporan,
  getLaporanDetail,
  updateStatusLaporan,
};
