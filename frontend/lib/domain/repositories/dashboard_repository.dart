import '../entities/dashboard_data.dart';

abstract class DashboardRepository {
  Future<DashboardDataEntity> getMahasiswaDashboard();
  Future<DashboardDataEntity> getAdminDashboard();
}
