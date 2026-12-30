import 'package:equatable/equatable.dart';

class LokasiEntity extends Equatable {
  final int idLokasi;
  final String namaGedung;
  final String lantai;
  final String namaRuangan;

  const LokasiEntity({
    required this.idLokasi,
    required this.namaGedung,
    required this.lantai,
    required this.namaRuangan,
  });

  String get labelLengkap => '$namaGedung · $lantai · $namaRuangan';

  @override
  List<Object?> get props => [idLokasi, namaGedung, lantai, namaRuangan];
}
