import '../../domain/entities/kategori.dart';

class KategoriModel extends KategoriEntity {
  const KategoriModel({
    required super.idKategori,
    required super.namaKategori,
    super.keterangan,
  });

  factory KategoriModel.fromJson(Map<String, dynamic> json) {
    return KategoriModel(
      idKategori: (json['id_kategori'] as num).toInt(),
      namaKategori: json['nama_kategori']?.toString() ?? '',
      keterangan: json['keterangan']?.toString(),
    );
  }
}
