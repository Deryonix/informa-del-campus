import 'package:dio/dio.dart';

import '../../../core/error/failures.dart';
import '../../../core/network/api_client.dart';
import '../../../domain/entities/dashboard_data.dart';
import '../../../domain/entities/laporan.dart';
import '../../models/laporan_model.dart';

class ManagementLaporanRemoteDataSource {
  final ApiClient apiClient;

  ManagementLaporanRemoteDataSource(this.apiClient);

  Future<LaporanList> getAdminLaporan({
    String? status,
    String? urgensi,
    String? search,
  }) async {
    try {
      final query = <String, dynamic>{};
      if (status != null && status.isNotEmpty && status != 'Semua') {
        query['status'] = status;
      }
      if (urgensi != null && urgensi.isNotEmpty && urgensi != 'Semua') {
        query['urgensi'] = urgensi;
      }
      if (search != null && search.trim().isNotEmpty) {
        query['search'] = search.trim();
      }

      final response = await apiClient.dio.get(
        '/admin/laporan',
        queryParameters: query.isEmpty ? null : query,
      );

      final raw = response.data;
      final list = <LaporanEntity>[];
      if (raw is Map && raw['data'] is List) {
        for (final item in raw['data'] as List) {
          if (item is Map) {
            list.add(LaporanModel.fromJson(Map<String, dynamic>.from(item)));
          }
        }
      }
      return list;
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  Future<LaporanEntity> getAdminLaporanDetail(int idLaporan) async {
    try {
      final response = await apiClient.dio.get('/admin/laporan/$idLaporan');
      final raw = response.data;
      if (raw is! Map || raw['data'] is! Map) {
        throw const Failure('Format respons detail laporan admin tidak valid.');
      }
      return LaporanModel.fromJson(
        Map<String, dynamic>.from(raw['data'] as Map),
      );
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }

  Future<void> updateStatusLaporan({
    required int idLaporan,
    required String statusBaru,
    required String catatanAdmin,
    String? fotoPerbaikanPath,
  }) async {
    try {
      final map = <String, dynamic>{
        'status_baru': statusBaru,
        'catatan_admin': catatanAdmin,
      };

      if (fotoPerbaikanPath != null && fotoPerbaikanPath.isNotEmpty) {
        final fileName = fotoPerbaikanPath.split(RegExp(r'[\\/]')).last;
        final lower = fileName.toLowerCase();
        String subType = 'jpeg';
        if (lower.endsWith('.png')) {
          subType = 'png';
        } else if (lower.endsWith('.webp')) {
          subType = 'webp';
        }

        map['foto_perbaikan'] = await MultipartFile.fromFile(
          fotoPerbaikanPath,
          filename: fileName,
          contentType: DioMediaType('image', subType),
        );
      }

      await apiClient.dio.patch(
        '/admin/laporan/$idLaporan/status',
        data: FormData.fromMap(map),
      );
    } on DioException catch (e) {
      throw Failure.fromDio(e);
    }
  }
}
