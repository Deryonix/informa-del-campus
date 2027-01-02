import 'package:equatable/equatable.dart';

abstract class ManagementLaporanEvent extends Equatable {
  const ManagementLaporanEvent();

  @override
  List<Object?> get props => [];
}

class ManagementLaporanListRequested extends ManagementLaporanEvent {
  final String statusFilter;
  final String urgensiFilter;
  final String searchQuery;

  const ManagementLaporanListRequested({
    this.statusFilter = 'Semua',
    this.urgensiFilter = 'Semua',
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [statusFilter, urgensiFilter, searchQuery];
}

class ManagementLaporanDetailRequested extends ManagementLaporanEvent {
  final int idLaporan;

  const ManagementLaporanDetailRequested(this.idLaporan);

  @override
  List<Object?> get props => [idLaporan];
}

class ManagementStatusUpdated extends ManagementLaporanEvent {
  final int idLaporan;
  final String statusBaru;
  final String catatanAdmin;
  final String? fotoPerbaikanPath;

  const ManagementStatusUpdated({
    required this.idLaporan,
    required this.statusBaru,
    required this.catatanAdmin,
    this.fotoPerbaikanPath,
  });

  @override
  List<Object?> get props => [
    idLaporan,
    statusBaru,
    catatanAdmin,
    fotoPerbaikanPath,
  ];
}
