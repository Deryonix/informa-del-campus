
import '../entities/admin_report.dart';

abstract class DashboardAdminRepository {
  Future<List<AdminReport>> getReports();
}
