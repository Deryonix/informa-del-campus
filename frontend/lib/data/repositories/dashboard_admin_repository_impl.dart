
import '../../domain/entities/admin_report.dart';
import '../../domain/repositories/dashboard_admin_repository.dart';

class DashboardAdminRepositoryImpl
    implements DashboardAdminRepository {
  @override
  Future<List<AdminReport>> getReports() async {
    // Data sementara untuk pengujian tampilan.
    // Nantinya diganti dengan pengambilan data dari REST API.

    return [
      AdminReport(
        id: 'R-204',
        title: 'Kerusakan AC Ruang Kuliah 302',
        reporterName: 'Ahmad Fauzi',
        reporterNpm: '210810101015',
        location: 'Gedung Fasilkom, Lt. 3',
        createdAt: DateTime(2026, 12, 20, 14, 20),
        status: 'Dilaporkan',
        urgency: 'Tinggi/Darurat',
        technicianDivision: 'Teknisi ME/AC',
      ),
      AdminReport(
        id: 'R-203',
        title: 'Atap Bocor dan Rembesan Air',
        reporterName: 'Siti Rahma',
        reporterNpm: '210810101042',
        location: 'Perpustakaan Pusat, Lt. 2',
        createdAt: DateTime(2026, 12, 20, 10, 15),
        status: 'Diproses',
        urgency: 'Sedang',
        technicianDivision: 'Teknisi Sipil/Bangunan',
      ),
      AdminReport(
        id: 'R-202',
        title: 'Kerusakan Proyektor Kelas 401',
        reporterName: 'Randy Wijaya',
        reporterNpm: '210810101021',
        location: 'Gedung Fasilkom, Lt. 4',
        createdAt: DateTime(2026, 12, 20, 9, 45),
        status: 'Dilaporkan',
        urgency: 'Tinggi/Darurat',
        technicianDivision: 'Teknisi IT/Multimedia',
      ),
      AdminReport(
        id: 'R-201',
        title: 'Lampu Koridor Mati',
        reporterName: 'Budi Santoso',
        reporterNpm: '210810101088',
        location: 'Gedung Rektorat, Koridor Barat',
        createdAt: DateTime(2026, 12, 19, 16, 30),
        status: 'Selesai',
        urgency: 'Rendah',
        technicianDivision: 'Teknisi Kelistrikan',
      ),
    ];
  }
}
