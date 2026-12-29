import 'package:equatable/equatable.dart';

class RiwayatEntity extends Equatable {
  final int idRiwayat;
  final int idLaporan;
  final int idAdmin;
  final String namaAdmin;
  final String statusSebelumnya;
  final String statusBaru;
  final String catatanAdmin;
  final String? fotoPerbaikan;
  final DateTime waktuUpdate;

  const RiwayatEntity({
    required this.idRiwayat,
    required this.idLaporan,
    required this.idAdmin,
    required this.namaAdmin,
    required this.statusSebelumnya,
    required this.statusBaru,
    required this.catatanAdmin,
    this.fotoPerbaikan,
    required this.waktuUpdate,
  });

  @override
  List<Object?> get props => [
    idRiwayat,
    idLaporan,
    idAdmin,
    namaAdmin,
    statusSebelumnya,
    statusBaru,
    catatanAdmin,
    fotoPerbaikan,
    waktuUpdate,
  ];
}
