import '../../domain/entities/dashboard_data.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/remote/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;

  DashboardRepositoryImpl(this.remoteDataSource);

  @override
  Future<DashboardDataEntity> getMahasiswaDashboard() {
    return remoteDataSource.getMahasiswaDashboard();
  }

  @override
  Future<DashboardDataEntity> getAdminDashboard() {
    return remoteDataSource.getAdminDashboard();
  }
}
