import 'package:equatable/equatable.dart';

import 'laporan.dart';

typedef LaporanList = List<LaporanEntity>;

class DashboardSummaryEntity extends Equatable {
  final int total;
  final int dilaporkan;
  final int diproses;
  final int selesai;
  final int urgensiTinggi;

  const DashboardSummaryEntity({
    this.total = 0,
    this.dilaporkan = 0,
    this.diproses = 0,
    this.selesai = 0,
    this.urgensiTinggi = 0,
  });

  @override
  List<Object?> get props => [
    total,
    dilaporkan,
    diproses,
    selesai,
    urgensiTinggi,
  ];
}

class DashboardDataEntity extends Equatable {
  final DashboardSummaryEntity summary;
  final LaporanList laporanTerbaru;

  const DashboardDataEntity({
    required this.summary,
    required this.laporanTerbaru,
  });

  @override
  List<Object?> get props => [summary, laporanTerbaru];
}
