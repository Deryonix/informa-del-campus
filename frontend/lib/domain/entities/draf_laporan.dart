import 'package:equatable/equatable.dart';

class DrafLaporanEntity extends Equatable {
  final int? id;
  final int? idKategori;
  final int? idLokasi;
  final String judulLaporan;
  final String deskripsi;
  final String? fotoPath;
  final DateTime updatedAt;

  const DrafLaporanEntity({
    this.id,
    this.idKategori,
    this.idLokasi,
    required this.judulLaporan,
    required this.deskripsi,
    this.fotoPath,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    idKategori,
    idLokasi,
    judulLaporan,
    deskripsi,
    fotoPath,
    updatedAt,
  ];
}
