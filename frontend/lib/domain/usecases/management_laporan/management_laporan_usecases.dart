import '../../entities/dashboard_data.dart';
import '../../entities/laporan.dart';
import '../../repositories/management_laporan_repository.dart';

class GetAdminLaporanUseCase {
  final ManagementLaporanRepository repository;

  GetAdminLaporanUseCase(this.repository);

  Future<LaporanList> call({String? status, String? urgensi, String? search}) {
    return repository.getAdminLaporan(
      status: status,
      urgensi: urgensi,
      search: search,
    );
  }
}

class GetAdminLaporanDetailUseCase {
  final ManagementLaporanRepository repository;

  GetAdminLaporanDetailUseCase(this.repository);

  Future<LaporanEntity> call(int idLaporan) {
    return repository.getAdminLaporanDetail(idLaporan);
  }
}

class UpdateStatusLaporanUseCase {
  final ManagementLaporanRepository repository;

  UpdateStatusLaporanUseCase(this.repository);

  Future<void> call({
    required int idLaporan,
    required String statusBaru,
    required String catatanAdmin,
    String? fotoPerbaikanPath,
  }) {
    return repository.updateStatusLaporan(
      idLaporan: idLaporan,
      statusBaru: statusBaru,
      catatanAdmin: catatanAdmin,
      fotoPerbaikanPath: fotoPerbaikanPath,
    );
  }
}
