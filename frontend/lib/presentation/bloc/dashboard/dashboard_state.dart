import 'package:equatable/equatable.dart';

import '../../../domain/entities/dashboard_data.dart';

enum DashboardStatus { initial, loading, loaded, error }

class DashboardState extends Equatable {
  final DashboardStatus status;
  final DashboardSummaryEntity summary;
  final LaporanList laporanTerbaru;
  final int drafCount;
  final String? message;

  const DashboardState({
    this.status = DashboardStatus.initial,
    this.summary = const DashboardSummaryEntity(),
    this.laporanTerbaru = const [],
    this.drafCount = 0,
    this.message,
  });

  DashboardState copyWith({
    DashboardStatus? status,
    DashboardSummaryEntity? summary,
    LaporanList? laporanTerbaru,
    int? drafCount,
    String? message,
  }) {
    return DashboardState(
      status: status ?? this.status,
      summary: summary ?? this.summary,
      laporanTerbaru: laporanTerbaru ?? this.laporanTerbaru,
      drafCount: drafCount ?? this.drafCount,
      message: message,
    );
  }

  @override
  List<Object?> get props => [
    status,
    summary,
    laporanTerbaru,
    drafCount,
    message,
  ];
}
