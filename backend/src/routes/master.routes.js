const express = require("express");
const router = express.Router();
const { getKategori, getLokasi } = require("../controllers/master.controller");

router.get("/kategori", getKategori);
router.get("/lokasi", getLokasi);

module.exports = router;
