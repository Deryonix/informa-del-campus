import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/routes/app_router.dart';
import '../../bloc/management_laporan/management_laporan_bloc.dart';
import '../../bloc/management_laporan/management_laporan_event.dart';
import '../../bloc/management_laporan/management_laporan_state.dart';
import '../../widgets/laporan_card.dart';

class AdminLaporanListPage extends StatefulWidget {
  final String? initialUrgensi;

  const AdminLaporanListPage({super.key, this.initialUrgensi});

  @override
  State<AdminLaporanListPage> createState() => _AdminLaporanListPageState();
}

class _AdminLaporanListPageState extends State<AdminLaporanListPage> {
  static const _statusOptions = ['Semua', 'Dilaporkan', 'Diproses', 'Selesai'];
  static const _urgensiOptions = ['Semua', 'Tinggi', 'Sedang', 'Rendah'];

  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final initialUrgensi =
        (widget.initialUrgensi != null &&
            _urgensiOptions.contains(widget.initialUrgensi))
        ? widget.initialUrgensi!
        : 'Semua';
    context.read<ManagementLaporanBloc>().add(
      ManagementLaporanListRequested(
        statusFilter: 'Semua',
        urgensiFilter: initialUrgensi,
        searchQuery: '',
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _fetchList({String? status, String? urgensi, String? search}) {
    final bloc = context.read<ManagementLaporanBloc>();
    final current = bloc.state;
    bloc.add(
      ManagementLaporanListRequested(
        statusFilter: status ?? current.activeStatusFilter,
        urgensiFilter: urgensi ?? current.activeUrgensiFilter,
        searchQuery: search ?? _searchController.text.trim(),
      ),
    );
  }

  Future<void> _openDetail(int idLaporan) async {
    await Navigator.pushNamed(
      context,
      AppRouter.adminLaporanDetail,
      arguments: idLaporan,
    );
    if (mounted) {
      _fetchList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.adminAccent,
        foregroundColor: Colors.white,
        title: const Text('Manajemen Laporan'),
      ),
      body: BlocConsumer<ManagementLaporanBloc, ManagementLaporanState>(
        listenWhen: (prev, curr) =>
            prev.searchQuery != curr.searchQuery && curr.searchQuery.isEmpty,
        listener: (context, state) {
          if (_searchController.text.isNotEmpty) {
            _searchController.clear();
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Container(
                color: AppColors.surface,
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _searchController,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _fetchList(),
                      decoration: InputDecoration(
                        hintText:
                            'Cari judul, kode tiket, atau nama pelapor...',
                        isDense: true,
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_searchController.text.isNotEmpty)
                              IconButton(
                                icon: const Icon(Icons.clear, size: 18),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                  _fetchList(search: '');
                                },
                              ),
                            IconButton(
                              icon: const Icon(
                                Icons.arrow_forward,
                                color: AppColors.adminAccent,
                              ),
                              onPressed: _fetchList,
                            ),
                          ],
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Status',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final s in _statusOptions) ...[
                            ChoiceChip(
                              label: Text(s),
                              selected: state.activeStatusFilter == s,
                              selectedColor: AppColors.adminAccentLight,
                              labelStyle: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: state.activeStatusFilter == s
                                    ? AppColors.adminAccent
                                    : AppColors.textSecondary,
                              ),
                              onSelected: (_) => _fetchList(status: s),
                            ),
                            const SizedBox(width: 6),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Urgensi AI',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final u in _urgensiOptions) ...[
                            ChoiceChip(
                              label: Text(u),
                              selected: state.activeUrgensiFilter == u,
                              selectedColor: AppColors.adminAccentLight,
                              labelStyle: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: state.activeUrgensiFilter == u
                                    ? AppColors.adminAccent
                                    : AppColors.textSecondary,
                              ),
                              onSelected: (_) => _fetchList(urgensi: u),
                            ),
                            const SizedBox(width: 6),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.border),
              Expanded(child: _buildListBody(state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildListBody(ManagementLaporanState state) {
    if (state.status == ManagementStatus.loading && state.laporanList.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ManagementStatus.error && state.laporanList.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                state.message ?? 'Gagal memuat daftar laporan.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.urgensiTinggiText),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.adminAccent,
                ),
                onPressed: _fetchList,
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (state.laporanList.isEmpty) {
      return RefreshIndicator(
        color: AppColors.adminAccent,
        onRefresh: () async {
          _fetchList();
          await Future<void>.delayed(const Duration(milliseconds: 400));
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(32),
          children: const [
            SizedBox(height: 60),
            Icon(Icons.search_off, size: 52, color: AppColors.textSecondary),
            SizedBox(height: 10),
            Text(
              'Tidak ada laporan yang cocok dengan filter.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.adminAccent,
      onRefresh: () async {
        _fetchList();
        await Future<void>.delayed(const Duration(milliseconds: 400));
      },
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        itemCount: state.laporanList.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = state.laporanList[index];
          return LaporanCard(
            laporan: item,
            showPelapor: true,
            onTap: () => _openDetail(item.idLaporan),
          );
        },
      ),
    );
  }
}
