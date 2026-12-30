require("dotenv").config();
const path = require("path");
const express = require("express");
const cors = require("cors");
const multer = require("multer");
const pool = require("./config/db");

const masterRoutes = require("./routes/master.routes");
// Route fitur akan diaktifkan di branch chore/wire-app setelah semua PR fitur masuk:
// const authRoutes = require("./routes/auth.routes");
// const laporanRoutes = require("./routes/laporan.routes");
// const dashboardRoutes = require("./routes/dashboard.routes");
// const riwayatRoutes = require("./routes/riwayat.routes");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use("/uploads", express.static(path.join(__dirname, "../uploads")));

app.get("/api/health", async (req, res) => {
  try {
    const [rows] = await pool.query(
      "SELECT COUNT(*) AS total_tabel FROM information_schema.tables WHERE table_schema = ?",
      [process.env.DB_NAME],
    );
    res.json({
      status: "ok",
      database: process.env.DB_NAME,
      total_tabel: rows[0].total_tabel,
    });
  } catch (err) {
    res.status(500).json({ status: "error", message: err.message });
  }
});

app.use("/api", masterRoutes);
// app.use("/api/auth", authRoutes);
// app.use("/api", laporanRoutes);
// app.use("/api/dashboard", dashboardRoutes);
// app.use("/api", riwayatRoutes);

// Error handler (termasuk error ukuran/format foto multer)
app.use((err, req, res, next) => {
  if (err instanceof multer.MulterError) {
    return res.status(400).json({ status: "error", message: err.message });
  }
  if (err) {
    return res.status(400).json({ status: "error", message: err.message });
  }
  next();
});

app.listen(PORT, () => {
  console.log(`Server berjalan di http://localhost:${PORT}`);
});
