import 'package:dio/dio.dart';

import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/entities/dashboard_data.dart';
import '../../../domain/entities/laporan.dart';
import '../../models/laporan_model.dart';

class DashboardRemoteDataSource {
  final ApiClient apiClient;

  DashboardRemoteDataSource(this.apiClient);

  Future<DashboardDataEntity> getMahasiswaDashboard() async {
    try {
      final response = await apiClient.dio.get('/dashboard/mahasiswa');
      return _parseDashboard(response.data);
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  Future<DashboardDataEntity> getAdminDashboard() async {
    try {
      final response = await apiClient.dio.get('/dashboard/admin');
      return _parseDashboard(response.data);
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  DashboardDataEntity _parseDashboard(dynamic raw) {
    if (raw is! Map || raw['data'] is! Map) {
      throw const Failure('Format respons dashboard tidak valid.');
    }

    final dataMap = Map<String, dynamic>.from(raw['data'] as Map);
    final rawSummary = dataMap['summary'];
    final summaryMap = rawSummary is Map
        ? Map<String, dynamic>.from(rawSummary)
        : <String, dynamic>{};

    final summary = DashboardSummaryEntity(
      total: (summaryMap['total'] as num?)?.toInt() ?? 0,
      dilaporkan: (summaryMap['dilaporkan'] as num?)?.toInt() ?? 0,
      diproses: (summaryMap['diproses'] as num?)?.toInt() ?? 0,
      selesai: (summaryMap['selesai'] as num?)?.toInt() ?? 0,
      urgensiTinggi: (summaryMap['urgensi_tinggi'] as num?)?.toInt() ?? 0,
    );

    final terbaru = <LaporanEntity>[];
    final rawList = dataMap['laporan_terbaru'];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map) {
          terbaru.add(LaporanModel.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }

    return DashboardDataEntity(summary: summary, laporanTerbaru: terbaru);
  }
}
