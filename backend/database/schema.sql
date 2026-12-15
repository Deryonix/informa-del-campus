CREATE DATABASE IF NOT EXISTS db_informa_del_campus;
USE db_informa_del_campus;

-- 1. Tabel Master: roles
CREATE TABLE roles (
    id_role INT AUTO_INCREMENT PRIMARY KEY,
    nama_role VARCHAR(30) NOT NULL,
    deskripsi VARCHAR(100) NULL
);

-- 2. Tabel Master: users
CREATE TABLE users (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    id_role INT NOT NULL,
    nama_lengkap VARCHAR(100) NOT NULL,
    nim VARCHAR(20) UNIQUE NULL,
    prodi VARCHAR(60) NULL,
    fakultas VARCHAR(60) NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    fcm_token VARCHAR(255) NULL,
    CONSTRAINT fk_users_role FOREIGN KEY (id_role) REFERENCES roles(id_role)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 3. Tabel Master: kategori_fasilitas
CREATE TABLE kategori_fasilitas (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL,
    keterangan TEXT NULL
);

-- 4. Tabel Master: lokasi_kampus
CREATE TABLE lokasi_kampus (
    id_lokasi INT AUTO_INCREMENT PRIMARY KEY,
    nama_gedung VARCHAR(80) NOT NULL,
    lantai VARCHAR(30) NOT NULL,
    nama_ruangan VARCHAR(80) NOT NULL
);

-- 5. Tabel Transaksi Utama: laporan_kerusakan
CREATE TABLE laporan_kerusakan (
    id_laporan INT AUTO_INCREMENT PRIMARY KEY,
    kode_tiket VARCHAR(20) UNIQUE NOT NULL,
    id_user INT NOT NULL,
    id_kategori INT NOT NULL,
    id_lokasi INT NOT NULL,
    judul_laporan VARCHAR(150) NOT NULL,
    deskripsi TEXT NOT NULL,
    foto_kerusakan VARCHAR(255) NOT NULL,
    rekomendasi_divisi VARCHAR(60) NULL,
    tingkat_urgensi ENUM('Rendah', 'Sedang', 'Tinggi') NOT NULL DEFAULT 'Rendah',
    skor_urgensi FLOAT NOT NULL DEFAULT 0.0,
    status_laporan ENUM('Dilaporkan', 'Diproses', 'Selesai') NOT NULL DEFAULT 'Dilaporkan',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_laporan_user FOREIGN KEY (id_user) REFERENCES users(id_user)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_laporan_kategori FOREIGN KEY (id_kategori) REFERENCES kategori_fasilitas(id_kategori)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_laporan_lokasi FOREIGN KEY (id_lokasi) REFERENCES lokasi_kampus(id_lokasi)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 6. Tabel Child: riwayat_penanganan
CREATE TABLE riwayat_penanganan (
    id_riwayat INT AUTO_INCREMENT PRIMARY KEY,
    id_laporan INT NOT NULL,
    id_admin INT NOT NULL,
    status_sebelumnya ENUM('Dilaporkan', 'Diproses') NOT NULL,
    status_baru ENUM('Diproses', 'Selesai') NOT NULL,
    catatan_admin TEXT NOT NULL,
    foto_perbaikan VARCHAR(255) NULL,
    waktu_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_riwayat_laporan FOREIGN KEY (id_laporan) REFERENCES laporan_kerusakan(id_laporan)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_riwayat_admin FOREIGN KEY (id_admin) REFERENCES users(id_user)
        ON UPDATE CASCADE ON DELETE RESTRICT
);