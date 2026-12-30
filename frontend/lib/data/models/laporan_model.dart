import '../../domain/entities/laporan.dart';
import 'riwayat_model.dart';

class LaporanModel extends LaporanEntity {
  const LaporanModel({
    required super.idLaporan,
    required super.kodeTiket,
    required super.idUser,
    required super.idKategori,
    required super.idLokasi,
    required super.judulLaporan,
    required super.deskripsi,
    required super.fotoKerusakan,
    super.rekomendasiDivisi,
    required super.tingkatUrgensi,
    required super.skorUrgensi,
    required super.statusLaporan,
    required super.createdAt,
    super.namaKategori,
    super.namaGedung,
    super.lantai,
    super.namaRuangan,
    super.namaPelapor,
    super.nimPelapor,
    super.ringkasanTindakan,
    super.riwayatPenanganan,
  });

  factory LaporanModel.fromJson(Map<String, dynamic> json) {
    final rawRiwayat = json['riwayat_penanganan'];
    final riwayatList = <RiwayatModel>[];
    if (rawRiwayat is List) {
      for (final item in rawRiwayat) {
        if (item is Map) {
          riwayatList.add(
            RiwayatModel.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

    return LaporanModel(
      idLaporan: (json['id_laporan'] as num).toInt(),
      kodeTiket: json['kode_tiket']?.toString() ?? '-',
      idUser: (json['id_user'] as num?)?.toInt() ?? 0,
      idKategori: (json['id_kategori'] as num?)?.toInt() ?? 0,
      idLokasi: (json['id_lokasi'] as num?)?.toInt() ?? 0,
      judulLaporan: json['judul_laporan']?.toString() ?? '',
      deskripsi: json['deskripsi']?.toString() ?? '',
      fotoKerusakan: json['foto_kerusakan']?.toString() ?? '',
      rekomendasiDivisi: json['rekomendasi_divisi']?.toString(),
      tingkatUrgensi: json['tingkat_urgensi']?.toString() ?? 'Rendah',
      skorUrgensi: (json['skor_urgensi'] as num?)?.toDouble() ?? 0.0,
      statusLaporan: json['status_laporan']?.toString() ?? 'Dilaporkan',
      createdAt:
          DateTime.tryParse(json['created_at']?.toString() ?? '')?.toLocal() ??
          DateTime.now(),
      namaKategori: json['nama_kategori']?.toString(),
      namaGedung: json['nama_gedung']?.toString(),
      lantai: json['lantai']?.toString(),
      namaRuangan: json['nama_ruangan']?.toString(),
      namaPelapor: json['nama_pelapor']?.toString(),
      nimPelapor: json['nim_pelapor']?.toString(),
      ringkasanTindakan: json['ringkasan_tindakan']?.toString(),
      riwayatPenanganan: riwayatList,
    );
  }
}
