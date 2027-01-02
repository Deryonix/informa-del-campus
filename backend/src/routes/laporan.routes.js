const express = require("express");
const router = express.Router();
const {
  getAdminLaporan,
  getLaporanDetail,
  updateStatusLaporan,
} = require("../controllers/laporan.controller");
const { verifyToken, requireRole } = require("../middlewares/auth.middleware");
const upload = require("../middlewares/upload.middleware");

// Admin (Management Laporan - Deri)
router.get(
  "/admin/laporan",
  verifyToken,
  requireRole("Admin"),
  getAdminLaporan,
);
router.get(
  "/admin/laporan/:id",
  verifyToken,
  requireRole("Admin"),
  getLaporanDetail,
);
router.patch(
  "/admin/laporan/:id/status",
  verifyToken,
  requireRole("Admin"),
  upload.single("foto_perbaikan"),
  updateStatusLaporan,
);

module.exports = router;
