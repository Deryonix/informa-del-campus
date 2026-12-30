import 'package:equatable/equatable.dart';

import '../../../domain/entities/dashboard_data.dart';
import '../../../domain/entities/laporan.dart';

enum ManagementStatus {
  initial,
  loading,
  loaded,
  updating,
  actionSuccess,
  error,
}

class ManagementLaporanState extends Equatable {
  final ManagementStatus status;
  final String activeStatusFilter;
  final String activeUrgensiFilter;
  final String searchQuery;
  final LaporanList laporanList;
  final LaporanEntity? detailLaporan;
  final String? message;

  const ManagementLaporanState({
    this.status = ManagementStatus.initial,
    this.activeStatusFilter = 'Semua',
    this.activeUrgensiFilter = 'Semua',
    this.searchQuery = '',
    this.laporanList = const [],
    this.detailLaporan,
    this.message,
  });

  ManagementLaporanState copyWith({
    ManagementStatus? status,
    String? activeStatusFilter,
    String? activeUrgensiFilter,
    String? searchQuery,
    LaporanList? laporanList,
    LaporanEntity? detailLaporan,
    String? message,
  }) {
    return ManagementLaporanState(
      status: status ?? this.status,
      activeStatusFilter: activeStatusFilter ?? this.activeStatusFilter,
      activeUrgensiFilter: activeUrgensiFilter ?? this.activeUrgensiFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      laporanList: laporanList ?? this.laporanList,
      detailLaporan: detailLaporan ?? this.detailLaporan,
      message: message,
    );
  }

  @override
  List<Object?> get props => [
    status,
    activeStatusFilter,
    activeUrgensiFilter,
    searchQuery,
    laporanList,
    detailLaporan,
    message,
  ];
}
