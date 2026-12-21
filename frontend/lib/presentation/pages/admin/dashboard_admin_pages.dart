import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/dashboard/admin_dashboard_bloc.dart';
import '../../bloc/dashboard/admin_dashboard_event.dart';
import '../../bloc/dashboard/admin_dashboard_state.dart';
import '../../../domain/entities/admin_report.dart';

class DashboardAdminPages extends StatelessWidget {
  const DashboardAdminPages({super.key});

  static const Color primaryBlue = Color(0xFF2456D9);
  static const Color backgroundColor = Color(0xFFF5F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: BlocBuilder<AdminDashboardBloc, AdminDashboardState>(
                builder: (context, state) {
                  if (state is AdminDashboardLoading ||
                      state is AdminDashboardInitial) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is AdminDashboardError) {
                    return Center(child: Text(state.message));
                  }

                  if (state is AdminDashboardLoaded) {
                    return _buildDashboardContent(context, state);
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(context),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: primaryBlue,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.verified_user_rounded,
              color: primaryBlue,
              size: 25,
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Informa Del Campus',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Dashboard Admin',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardContent(
    BuildContext context,
    AdminDashboardLoaded state,
  ) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildWelcomeCard(),
        const SizedBox(height: 20),

        _buildSearchField(context, state),
        const SizedBox(height: 22),

        _buildReportHeader(),
        const SizedBox(height: 12),

        _buildStatusFilter(context, state),
        const SizedBox(height: 16),

        _buildUrgencyFilter(context, state),
        const SizedBox(height: 18),

        if (state.filteredReports.isEmpty)
          _buildEmptyState()
        else
          ...state.filteredReports.map(
            (report) => _buildReportCard(context, report),
          ),
      ],
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE8EDF9),
            child: const Text(
              'MM',
              style: TextStyle(color: primaryBlue, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang, Mahessa',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SizedBox(height: 3),
              Text(
                'Admin Utama',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, int value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 5),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263653),
              ),
            ),
            const SizedBox(height: 4),
            FittedBox(child: Text(title, style: const TextStyle(fontSize: 10))),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context, AdminDashboardLoaded state) {
    return TextField(
      onChanged: (value) {
        context.read<AdminDashboardBloc>().add(SearchAdminReports(value));
      },
      decoration: InputDecoration(
        hintText: 'Cari laporan, ID, lokasi...',
        hintStyle: const TextStyle(fontSize: 13),
        prefixIcon: const Icon(Icons.search, size: 20),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildReportHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Daftar Laporan',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          'Laporan terbaru',
          style: TextStyle(fontSize: 11, color: primaryBlue),
        ),
      ],
    );
  }

  Widget _buildStatusFilter(BuildContext context, AdminDashboardLoaded state) {
    const filters = ['Semua', 'Dilaporkan', 'Diproses', 'Selesai'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Filter Status Laporan',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((filter) {
              final selected = state.selectedStatus == filter;

              return Padding(
                padding: const EdgeInsets.only(right: 7),
                child: FilterChip(
                  label: Text(filter),
                  selected: selected,
                  showCheckmark: false,
                  onSelected: (_) {
                    context.read<AdminDashboardBloc>().add(
                      FilterReportStatus(filter),
                    );
                  },
                  selectedColor: primaryBlue,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    fontSize: 11,
                    color: selected ? Colors.white : Colors.black87,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: selected ? primaryBlue : Colors.grey.shade300,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildUrgencyFilter(BuildContext context, AdminDashboardLoaded state) {
    const filters = ['Semua', 'Tinggi/Darurat', 'Sedang', 'Rendah'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Filter AI Smart Triage',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((filter) {
              final selected = state.selectedUrgency == filter;

              return Padding(
                padding: const EdgeInsets.only(right: 7),
                child: FilterChip(
                  label: Text(filter),
                  selected: selected,
                  showCheckmark: false,
                  onSelected: (_) {
                    context.read<AdminDashboardBloc>().add(
                      FilterReportUrgency(filter),
                    );
                  },
                  selectedColor: primaryBlue,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    fontSize: 11,
                    color: selected ? Colors.white : Colors.black87,
                  ),
                  side: BorderSide(
                    color: selected ? primaryBlue : Colors.grey.shade300,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildReportCard(BuildContext context, AdminReport report) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '#${report.id} - ${report.title}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              _statusBadge(report.status),
            ],
          ),
          const SizedBox(height: 9),

          _infoRow(
            Icons.person_outline,
            'Pelapor: ${report.reporterName} (${report.reporterNpm})',
          ),
          const SizedBox(height: 5),

          _infoRow(Icons.location_on_outlined, report.location),
          const SizedBox(height: 9),

          Wrap(
            spacing: 6,
            runSpacing: 5,
            children: [
              _urgencyBadge(report.urgency),
              _divisionBadge(report.technicianDivision),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 13,
                color: Colors.grey,
              ),
              const SizedBox(width: 5),
              Text(
                _formatDate(report.createdAt),
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: () {
                  // Navigasi ke halaman detail akan
                  // diintegrasikan bersama anggota Deri.
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Halaman detail belum diintegrasikan.'),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 0,
                  ),
                  minimumSize: const Size(0, 30),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Lihat Detail',
                  style: TextStyle(fontSize: 10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 13, color: Colors.grey),
        const SizedBox(width: 5),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 10))),
      ],
    );
  }

  Widget _statusBadge(String status) {
    Color color;

    switch (status) {
      case 'Dilaporkan':
        color = Colors.orange;
        break;
      case 'Diproses':
        color = Colors.blue;
        break;
      default:
        color = Colors.green;
    }

    return _smallBadge(status, color);
  }

  Widget _urgencyBadge(String urgency) {
    Color color;

    switch (urgency) {
      case 'Tinggi/Darurat':
        color = Colors.red;
        break;
      case 'Sedang':
        color = Colors.orange;
        break;
      default:
        color = Colors.green;
    }

    return _smallBadge('AI: $urgency', color);
  }

  Widget _divisionBadge(String division) {
    return _smallBadge(division, Colors.blue);
  }

  Widget _smallBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 9,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 35),
      child: Column(
        children: [
          Icon(Icons.inbox_outlined, size: 45, color: Colors.grey),
          SizedBox(height: 10),
          Text(
            'Tidak ada laporan ditemukan',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$day-$month-$year, $hour:$minute';
  }

  Widget _buildBottomNavigation(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: primaryBlue,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      onTap: (index) {
        if (index != 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Halaman ini belum diintegrasikan.')),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment_outlined),
          label: 'Daftar Laporan',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Profil Admin',
        ),
      ],
    );
  }
}
