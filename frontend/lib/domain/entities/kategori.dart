import 'package:equatable/equatable.dart';

class KategoriEntity extends Equatable {
  final int idKategori;
  final String namaKategori;
  final String? keterangan;

  const KategoriEntity({
    required this.idKategori,
    required this.namaKategori,
    this.keterangan,
  });

  @override
  List<Object?> get props => [idKategori, namaKategori, keterangan];
}
