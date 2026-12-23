import '../../entities/admin_report.dart';
import '../../repositories/dashboard_admin_repository.dart';

class GetAdminReports {
  final DashboardAdminRepository repository;

  GetAdminReports(this.repository);

  Future<List<AdminReport>> call() {
    return repository.getReports();
  }
}
