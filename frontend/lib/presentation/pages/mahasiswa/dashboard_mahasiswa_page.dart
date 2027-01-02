import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/dashboard/dashboard_bloc.dart';
import '../../bloc/dashboard/dashboard_event.dart';
import '../../bloc/dashboard/dashboard_state.dart';

class DashboardMahasiswaPage extends StatelessWidget {
  final bool pakaiDataContoh;
  final VoidCallback? onNavigateToLapor;
  final VoidCallback? onNavigateToRiwayat;
  final VoidCallback? onNavigateToProfil;

  const DashboardMahasiswaPage({
    super.key,
    this.pakaiDataContoh = false,
    this.onNavigateToLapor,
    this.onNavigateToRiwayat,
    this.onNavigateToProfil,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DashboardBloc()
        ..add(LoadDashboardDummyEvent(pakaiDataContoh: pakaiDataContoh)),
      child: _DashboardMahasiswaView(
        pakaiDataContoh: pakaiDataContoh,
        onNavigateToLapor: onNavigateToLapor,
        onNavigateToRiwayat: onNavigateToRiwayat,
        onNavigateToProfil: onNavigateToProfil,
      ),
    );
  }
}

class _DashboardMahasiswaView extends StatelessWidget {
  final bool pakaiDataContoh;
  final VoidCallback? onNavigateToLapor;
  final VoidCallback? onNavigateToRiwayat;
  final VoidCallback? onNavigateToProfil;

  const _DashboardMahasiswaView({
    required this.pakaiDataContoh,
    this.onNavigateToLapor,
    this.onNavigateToRiwayat,
    this.onNavigateToProfil,
  });

  static const Color _primaryBlue = Color(0xFF1D4ED8);
  static const Color _navyCard = Color(0xFF0F295C);
  static const Color _softBlueBg = Color(0xFFEFF4FF);
  static const Color _background = Color(0xFFF7F9FC);
  static const Color _surface = Colors.white;
  static const Color _textPrimary = Color(0xFF0F172A);
  static const Color _textSecondary = Color(0xFF64748B);
  static const Color _border = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: _background,
          appBar: AppBar(
            backgroundColor: _surface,
            elevation: 0,
            scrolledUnderElevation: 0,
            titleSpacing: 16,
            title: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: _softBlueBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.account_balance_outlined,
                    color: _primaryBlue,
                    size: 19,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Informa Del Campus',
                  style: TextStyle(
                    color: _textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _softBlueBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'MAHASISWA',
                      style: TextStyle(
                        color: _primaryBlue,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: RefreshIndicator(
            color: _primaryBlue,
            onRefresh: () async {
              context.read<DashboardBloc>().add(
                    LoadDashboardDummyEvent(pakaiDataContoh: pakaiDataContoh),
                  );
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _softBlueBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'LAYANAN MAHASISWA',
                      style: TextStyle(
                        color: _primaryBlue,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Halo, ${state.namaMahasiswa}',
                  style: const TextStyle(
                    color: _textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Laporkan kerusakan fasilitas kampus dan pantau perbaikannya.',
                  style: TextStyle(
                    color: _textSecondary,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                _buildHeroCard(context),
                const SizedBox(height: 24),
                const Text(
                  'Laporan terakhir',
                  style: TextStyle(
                    color: _textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                if (state.status == DashboardUiStatus.loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 28),
                    child: Center(
                      child: CircularProgressIndicator(color: _primaryBlue),
                    ),
                  )
                else
                  _buildLaporanTerakhirSection(state.laporanTerakhir),
              ],
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.selectedTab,
            type: BottomNavigationBarType.fixed,
            backgroundColor: _surface,
            selectedItemColor: _primaryBlue,
            unselectedItemColor: _textSecondary,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            onTap: (index) {
              context
                  .read<DashboardBloc>()
                  .add(ChangeDashboardTabEvent(index));
              if (index == 1) onNavigateToLapor?.call();
              if (index == 2) onNavigateToRiwayat?.call();
              if (index == 3) onNavigateToProfil?.call();
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_circle_outline),
                activeIcon: Icon(Icons.add_circle),
                label: 'Lapor',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long_outlined),
                activeIcon: Icon(Icons.receipt_long),
                label: 'Riwayat',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _navyCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.add, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ada fasilitas yang rusak?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Sertakan lokasi dan foto agar admin dapat memeriksanya.',
            style: TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (onNavigateToLapor != null) {
                  onNavigateToLapor!();
                } else {
                  context
                      .read<DashboardBloc>()
                      .add(const ChangeDashboardTabEvent(1));
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Buat laporan',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLaporanTerakhirSection(LaporanRingkasanDummy? laporan) {
    if (laporan == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _softBlueBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.description_outlined,
                color: _primaryBlue,
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Belum ada laporan',
                    style: TextStyle(
                      color: _textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Laporan yang dikirim akan muncul di sini.',
                    style: TextStyle(color: _textSecondary, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return InkWell(
      onTap: onNavigateToRiwayat,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  laporan.kodeTiket,
                  style: const TextStyle(
                    color: _primaryBlue,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _softBlueBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    laporan.statusLaporan,
                    style: const TextStyle(
                      color: _primaryBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              laporan.judulLaporan,
              style: const TextStyle(
                color: _textPrimary,
                fontWeight: FontWeight.w700,
                fontSize: 15.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${laporan.namaGedung} · ${laporan.namaRuangan}',
              style: const TextStyle(color: _textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Text(
              '${laporan.createdAt} · Urgensi ${laporan.tingkatUrgensi}',
              style: const TextStyle(color: _textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}