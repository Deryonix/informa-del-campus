USE db_informa_del_campus;

INSERT INTO roles (nama_role, deskripsi) VALUES
('Mahasiswa', 'Pelapor kerusakan fasilitas kampus'),
('Admin', 'Pengelola sarana dan prasarana kampus');

INSERT INTO kategori_fasilitas (nama_kategori, keterangan) VALUES
('Ruang Kelas', 'Papan tulis, proyektor, pintu, jendela, dan lampu ruang kelas'),
('Laboratorium', 'Perangkat komputer, jaringan, proyektor lab, dan kelistrikan lab'),
('Toilet', 'Saluran air, kran, kloset, wastafel, dan kebersihan sanitasi'),
('AC', 'Pendingin ruangan tidak dingin, bocor air, atau mati total'),
('Meja', 'Meja belajar mahasiswa dan meja dosen'),
('Kursi', 'Kursi kuliah dan kursi laboratorium'),
('Fasilitas Lainnya', 'Stopkontak, Wi-Fi, koridor, dan fasilitas penunjang umum');

INSERT INTO lokasi_kampus (nama_gedung, lantai, nama_ruangan) VALUES
('Gedung Utama', 'Lantai 1', 'Ruang 1.1'),
('Gedung Utama', 'Lantai 2', 'Lab 2'),
('Gedung Utama', 'Lantai 2', 'Ruang 2.3'),
('Gedung Utama', 'Lantai 3', 'Ruang 3.1'),
('Gedung Lab', 'Lantai 1', 'Lab Komputer 1'),
('Gedung Lab', 'Lantai 2', 'Lab Jaringan');