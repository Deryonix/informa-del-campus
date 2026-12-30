require("dotenv").config();
const bcrypt = require("bcryptjs");
const pool = require("../src/config/db");

async function seedUsers() {
  try {
    const [roles] = await pool.query("SELECT id_role, nama_role FROM roles");
    const roleMap = Object.fromEntries(
      roles.map((r) => [r.nama_role, r.id_role]),
    );

    if (!roleMap.Mahasiswa || !roleMap.Admin) {
      throw new Error(
        "Tabel roles belum terisi. Import seed.sql terlebih dahulu.",
      );
    }

    const adminPass = await bcrypt.hash("admin123", 10);
    const mhsPass = await bcrypt.hash("mahasiswa123", 10);

    await pool.query(
      `INSERT IGNORE INTO users
       (id_role, nama_lengkap, nim, prodi, fakultas, email, password)
       VALUES (?, ?, ?, ?, ?, ?, ?), (?, ?, ?, ?, ?, ?, ?)`,
      [
        roleMap.Admin,
        "Admin Sarpras",
        null,
        null,
        null,
        "admin@amikompurwokerto.ac.id",
        adminPass,
        roleMap.Mahasiswa,
        "Deri Irawan",
        "23SA11A075",
        "Informatika",
        "Fakultas Ilmu Komputer",
        "deri@students.amikompurwokerto.ac.id",
        mhsPass,
      ],
    );

    console.log("Seed akun dummy selesai:");
    console.log("- Admin     : admin@amikompurwokerto.ac.id / admin123");
    console.log(
      "- Mahasiswa : deri@students.amikompurwokerto.ac.id / mahasiswa123",
    );
  } catch (err) {
    console.error("Gagal seed users:", err.message);
  } finally {
    await pool.end();
  }
}

seedUsers();
