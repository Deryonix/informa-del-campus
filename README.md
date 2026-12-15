# Informa Del Campus — Aplikasi Pelaporan Kerusakan Fasilitas Kampus

Project Mata Kuliah **Aplikasi Pemrograman Mobile Lanjut**  
Program Studi Informatika — Fakultas Ilmu Komputer, Universitas Amikom Purwokerto (2026)  
Dosen Pengampu: **Nandang Hermanto, M.Kom.**

## Struktur Repository

- `frontend/` — Aplikasi Mobile Flutter (Clean Architecture, BLoC, SQLite Draf Lokal, Firebase Auth & FCM)
- `backend/` — REST API Server, Integrasi AI Smart Triage & Deteksi Urgensi, serta Skema Database MySQL

## Anggota Kelompok & Pembagian Tugas

| No  | Nama                   | NIM        | Frontend                            | Backend                                  | Fitur                             |
| --- | ---------------------- | ---------- | ----------------------------------- | ---------------------------------------- | --------------------------------- |
| 1   | Deri Irawan            | 23SA11A075 | Detail Laporan Admin                | API Pengelolaan & Pengambilan Laporan    | Management Laporan Admin          |
| 2   | Mahessa Tegar Rajendra | 24SA11A019 | Dashboard Admin & Tampilan Hasil AI | Integrasi LLM API & Endpoint Analisis AI | Dashboard Admin & AI Smart Triage |
| 3   | Ikmal Aulia Rahman     | 24SA11A067 | Halaman Dashboard Mahasiswa         | API Pengambilan Data Dashboard           | Dashboard Mahasiswa               |
| 4   | Mohamad Luthfi Arifin  | 24SA11A087 | Halaman Riwayat & Detail Status     | API Pembaruan Status & Riwayat           | Riwayat & Status Laporan          |
| 5   | Nur Fattah Tamam       | 24SA11A109 | Halaman Login & Registrasi          | API Autentikasi, Registrasi & Login      | Registrasi & Login                |
| 6   | Raka Abi Muyassar      | 24SA11A121 | Halaman Form Laporan                | API CRUD Laporan & Penyimpanan Draf      | Pelaporan Kerusakan & Draf        |

## Aturan Kolaborasi GitHub

1. Dilarang melakukan `push` langsung ke branch `main`.
2. Setiap anggota mengerjakan fitur di branch masing-masing (`feat/nama-modul`).
3. Penggabungan kode ke `main` dilakukan melalui **Pull Request (PR)** setelah fitur diuji.
