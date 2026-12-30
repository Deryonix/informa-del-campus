import '../../domain/entities/dashboard_data.dart';
import '../../domain/entities/laporan.dart';
import '../../domain/repositories/management_laporan_repository.dart';
import '../datasources/remote/management_laporan_remote_datasource.dart';

class ManagementLaporanRepositoryImpl implements ManagementLaporanRepository {
  final ManagementLaporanRemoteDataSource remoteDataSource;

  ManagementLaporanRepositoryImpl(this.remoteDataSource);

  @override
  Future<LaporanList> getAdminLaporan({
    String? status,
    String? urgensi,
    String? search,
  }) {
    return remoteDataSource.getAdminLaporan(
      status: status,
      urgensi: urgensi,
      search: search,
    );
  }

  @override
  Future<LaporanEntity> getAdminLaporanDetail(int idLaporan) {
    return remoteDataSource.getAdminLaporanDetail(idLaporan);
  }

  @override
  Future<void> updateStatusLaporan({
    required int idLaporan,
    required String statusBaru,
    required String catatanAdmin,
    String? fotoPerbaikanPath,
  }) {
    return remoteDataSource.updateStatusLaporan(
      idLaporan: idLaporan,
      statusBaru: statusBaru,
      catatanAdmin: catatanAdmin,
      fotoPerbaikanPath: fotoPerbaikanPath,
    );
  }
}
