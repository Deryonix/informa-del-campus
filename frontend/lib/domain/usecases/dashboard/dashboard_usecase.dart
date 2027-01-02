import '../../entities/dashboard_data.dart';
import '../../repositories/dashboard_repository.dart';

class GetMahasiswaDashboardUseCase {
  final DashboardRepository repository;

  GetMahasiswaDashboardUseCase(this.repository);

  Future<DashboardDataEntity> call() {
    return repository.getMahasiswaDashboard();
  }
}

class GetAdminDashboardUseCase {
  final DashboardRepository repository;

  GetAdminDashboardUseCase(this.repository);

  Future<DashboardDataEntity> call() {
    return repository.getAdminDashboard();
  }
}
