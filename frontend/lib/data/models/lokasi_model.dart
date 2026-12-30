import '../../domain/entities/lokasi.dart';

class LokasiModel extends LokasiEntity {
  const LokasiModel({
    required super.idLokasi,
    required super.namaGedung,
    required super.lantai,
    required super.namaRuangan,
  });

  factory LokasiModel.fromJson(Map<String, dynamic> json) {
    return LokasiModel(
      idLokasi: (json['id_lokasi'] as num).toInt(),
      namaGedung: json['nama_gedung']?.toString() ?? '',
      lantai: json['lantai']?.toString() ?? '',
      namaRuangan: json['nama_ruangan']?.toString() ?? '',
    );
  }
}
