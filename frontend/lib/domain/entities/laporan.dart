import 'package:equatable/equatable.dart';

import 'riwayat.dart';

class LaporanEntity extends Equatable {
  final int idLaporan;
  final String kodeTiket;
  final int idUser;
  final int idKategori;
  final int idLokasi;
  final String judulLaporan;
  final String deskripsi;
  final String fotoKerusakan;
  final String? rekomendasiDivisi;
  final String tingkatUrgensi;
  final double skorUrgensi;
  final String statusLaporan;
  final DateTime createdAt;
  final String? namaKategori;
  final String? namaGedung;
  final String? lantai;
  final String? namaRuangan;
  final String? namaPelapor;
  final String? nimPelapor;
  final String? ringkasanTindakan;
  final List<RiwayatEntity> riwayatPenanganan;

  const LaporanEntity({
    required this.idLaporan,
    required this.kodeTiket,
    required this.idUser,
    required this.idKategori,
    required this.idLokasi,
    required this.judulLaporan,
    required this.deskripsi,
    required this.fotoKerusakan,
    this.rekomendasiDivisi,
    required this.tingkatUrgensi,
    required this.skorUrgensi,
    required this.statusLaporan,
    required this.createdAt,
    this.namaKategori,
    this.namaGedung,
    this.lantai,
    this.namaRuangan,
    this.namaPelapor,
    this.nimPelapor,
    this.ringkasanTindakan,
    this.riwayatPenanganan = const [],
  });

  String get lokasiLabel => [
    namaGedung,
    namaRuangan,
  ].where((e) => e != null && e.isNotEmpty).join(' · ');

  @override
  List<Object?> get props => [
    idLaporan,
    kodeTiket,
    idUser,
    idKategori,
    idLokasi,
    judulLaporan,
    deskripsi,
    fotoKerusakan,
    rekomendasiDivisi,
    tingkatUrgensi,
    skorUrgensi,
    statusLaporan,
    createdAt,
    namaKategori,
    namaGedung,
    lantai,
    namaRuangan,
    namaPelapor,
    nimPelapor,
    ringkasanTindakan,
    riwayatPenanganan,
  ];
}
