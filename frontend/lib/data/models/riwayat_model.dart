import '../../domain/entities/riwayat.dart';

class RiwayatModel extends RiwayatEntity {
  const RiwayatModel({
    required super.idRiwayat,
    required super.idLaporan,
    required super.idAdmin,
    required super.namaAdmin,
    required super.statusSebelumnya,
    required super.statusBaru,
    required super.catatanAdmin,
    super.fotoPerbaikan,
    required super.waktuUpdate,
  });

  factory RiwayatModel.fromJson(Map<String, dynamic> json) {
    return RiwayatModel(
      idRiwayat: (json['id_riwayat'] as num).toInt(),
      idLaporan: (json['id_laporan'] as num).toInt(),
      idAdmin: (json['id_admin'] as num).toInt(),
      namaAdmin: json['nama_admin']?.toString() ?? 'Admin',
      statusSebelumnya: json['status_sebelumnya']?.toString() ?? 'Dilaporkan',
      statusBaru: json['status_baru']?.toString() ?? 'Diproses',
      catatanAdmin: json['catatan_admin']?.toString() ?? '',
      fotoPerbaikan: json['foto_perbaikan']?.toString(),
      waktuUpdate:
          DateTime.tryParse(json['waktu_update']?.toString() ?? '')
              ?.toLocal() ??
          DateTime.now(),
    );
  }
}
