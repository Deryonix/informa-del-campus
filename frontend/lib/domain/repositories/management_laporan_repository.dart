import '../entities/dashboard_data.dart';
import '../entities/laporan.dart';

abstract class ManagementLaporanRepository {
  Future<LaporanList> getAdminLaporan({
    String? status,
    String? urgensi,
    String? search,
  });

  Future<LaporanEntity> getAdminLaporanDetail(int idLaporan);

  Future<void> updateStatusLaporan({
    required int idLaporan,
    required String statusBaru,
    required String catatanAdmin,
    String? fotoPerbaikanPath,
  });
}
