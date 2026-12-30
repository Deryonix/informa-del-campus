import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/laporan.dart';
import '../../../domain/entities/riwayat.dart';
import '../../bloc/management_laporan/management_laporan_bloc.dart';
import '../../bloc/management_laporan/management_laporan_event.dart';
import '../../bloc/management_laporan/management_laporan_state.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/urgensi_badge.dart';

class AdminLaporanDetailPage extends StatefulWidget {
  final int idLaporan;

  const AdminLaporanDetailPage({super.key, required this.idLaporan});

  @override
  State<AdminLaporanDetailPage> createState() => _AdminLaporanDetailPageState();
}

class _AdminLaporanDetailPageState extends State<AdminLaporanDetailPage> {
  final _dateFormat = DateFormat('dd MMM yyyy, HH:mm');

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  void _loadDetail() {
    context.read<ManagementLaporanBloc>().add(
      ManagementLaporanDetailRequested(widget.idLaporan),
    );
  }

  void _openUpdateSheet({
    required int idLaporan,
    required String targetStatus,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) => _UpdateStatusSheet(
        targetStatus: targetStatus,
        onSubmit: (catatan, fotoPath) {
          context.read<ManagementLaporanBloc>().add(
            ManagementStatusUpdated(
              idLaporan: idLaporan,
              statusBaru: targetStatus,
              catatanAdmin: catatan,
              fotoPerbaikanPath: fotoPath,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ManagementLaporanBloc, ManagementLaporanState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (ModalRoute.of(context)?.isCurrent != true) return;

        if (state.status == ManagementStatus.actionSuccess &&
            state.message != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message!),
              backgroundColor: AppColors.adminAccent,
            ),
          );
        } else if (state.status == ManagementStatus.error &&
            state.message != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message!),
              backgroundColor: AppColors.urgensiTinggiText,
            ),
          );
        }
      },
      builder: (context, state) {
        final laporan = state.detailLaporan;
        final isUpdating = state.status == ManagementStatus.updating;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.adminAccent,
            foregroundColor: Colors.white,
            title: const Text('Detail Pemeriksaan'),
            actions: [
              IconButton(
                tooltip: 'Muat ulang',
                onPressed: isUpdating ? null : _loadDetail,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          bottomNavigationBar: laporan == null
              ? null
              : _buildBottomActionBar(laporan, isUpdating),
          body: _buildBody(state, laporan),
        );
      },
    );
  }

  Widget _buildBody(ManagementLaporanState state, LaporanEntity? laporan) {
    if (state.status == ManagementStatus.loading && laporan == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ManagementStatus.error && laporan == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                state.message ?? 'Gagal memuat detail laporan.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.urgensiTinggiText),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.adminAccent,
                ),
                onPressed: _loadDetail,
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
      );
    }

    if (laporan == null) return const SizedBox.shrink();

    return RefreshIndicator(
      color: AppColors.adminAccent,
      onRefresh: () async {
        _loadDetail();
        await Future<void>.delayed(const Duration(milliseconds: 400));
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeaderCard(laporan),
          const SizedBox(height: 14),
          _buildAiCard(laporan),
          const SizedBox(height: 14),
          _buildTimelineCard(laporan),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar(LaporanEntity laporan, bool isUpdating) {
    if (laporan.statusLaporan == 'Selesai') {
      return SafeArea(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: const BoxDecoration(
            color: AppColors.statusSelesaiBg,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle, color: AppColors.statusSelesaiText),
              SizedBox(width: 8),
              Text(
                'Laporan ini telah selesai ditangani',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.statusSelesaiText,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final isDilaporkan = laporan.statusLaporan == 'Dilaporkan';
    final targetStatus = isDilaporkan ? 'Diproses' : 'Selesai';
    final buttonColor = isDilaporkan
        ? AppColors.statusDiprosesText
        : AppColors.statusSelesaiText;
    final buttonLabel = isDilaporkan
        ? 'Tindak Lanjuti (Ubah ke Diproses)'
        : 'Selesaikan Laporan';
    final buttonIcon = isDilaporkan ? Icons.build_outlined : Icons.check_circle;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SizedBox(
          height: 48,
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: buttonColor),
            onPressed: isUpdating
                ? null
                : () => _openUpdateSheet(
                    idLaporan: laporan.idLaporan,
                    targetStatus: targetStatus,
                  ),
            icon: isUpdating
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Icon(buttonIcon),
            label: Text(isUpdating ? 'Menyimpan...' : buttonLabel),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(LaporanEntity laporan) {
    final imageUrl = ApiConstants.imageUrl(laporan.fotoKerusakan);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                laporan.kodeTiket,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.adminAccent,
                ),
              ),
              const Spacer(),
              Text(
                _dateFormat.format(laporan.createdAt),
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              StatusBadge(status: laporan.statusLaporan),
              UrgensiBadge(tingkat: laporan.tingkatUrgensi),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            laporan.judulLaporan,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          _DetailInfoRow(
            icon: Icons.person_outline,
            text:
                '${laporan.namaPelapor ?? '-'}${laporan.nimPelapor != null ? ' (${laporan.nimPelapor})' : ''}',
          ),
          const SizedBox(height: 4),
          _DetailInfoRow(
            icon: Icons.category_outlined,
            text: laporan.namaKategori ?? '-',
          ),
          const SizedBox(height: 4),
          _DetailInfoRow(
            icon: Icons.location_on_outlined,
            text:
                '${laporan.namaGedung ?? '-'} · ${laporan.lantai ?? '-'} · ${laporan.namaRuangan ?? '-'}',
          ),
          const SizedBox(height: 10),
          const Text(
            'Deskripsi Kerusakan',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            laporan.deskripsi,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          if (imageUrl.isNotEmpty) ...[
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  height: 100,
                  color: AppColors.statusDrafBg,
                  child: const Center(
                    child: Text('Foto kerusakan tidak dapat dimuat'),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAiCard(LaporanEntity laporan) {
    final skorPersen = (laporan.skorUrgensi * 100).round();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.adminAccentLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.adminAccent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.auto_awesome, size: 18, color: AppColors.adminAccent),
              SizedBox(width: 6),
              Text(
                'Rekomendasi AI Smart Triage',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.adminAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Rekomendasi Divisi: ${laporan.rekomendasiDivisi ?? 'Teknisi Umum'}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Skor Urgensi: $skorPersen% (${laporan.tingkatUrgensi})',
            style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
          ),
          if (laporan.ringkasanTindakan != null &&
              laporan.ringkasanTindakan!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              laporan.ringkasanTindakan!,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTimelineCard(LaporanEntity laporan) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Riwayat Penanganan',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          _AdminTimelineItem(
            title: 'Dilaporkan',
            timeText: _dateFormat.format(laporan.createdAt),
            subtitle:
                'Laporan dikirim oleh ${laporan.namaPelapor ?? 'Mahasiswa'}.',
            dotColor: AppColors.statusDilaporkanText,
            isLast: laporan.riwayatPenanganan.isEmpty,
          ),
          for (var i = 0; i < laporan.riwayatPenanganan.length; i++)
            _buildHistoryItem(
              laporan.riwayatPenanganan[i],
              isLast: i == laporan.riwayatPenanganan.length - 1,
            ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(RiwayatEntity item, {required bool isLast}) {
    final isSelesai = item.statusBaru.toLowerCase() == 'selesai';
    final dotColor = isSelesai
        ? AppColors.statusSelesaiText
        : AppColors.statusDiprosesText;
    final fotoUrl = ApiConstants.imageUrl(item.fotoPerbaikan);

    return _AdminTimelineItem(
      title: '${item.statusSebelumnya} -> ${item.statusBaru}',
      timeText: _dateFormat.format(item.waktuUpdate),
      subtitle: '${item.catatanAdmin}\nOleh: ${item.namaAdmin}',
      dotColor: dotColor,
      fotoPerbaikanUrl: fotoUrl.isNotEmpty ? fotoUrl : null,
      fotoLabel: isSelesai
          ? 'Bukti Foto Perbaikan:'
          : 'Foto Proses Penanganan:',
      fotoLabelColor: dotColor,
      isLast: isLast,
    );
  }
}

class _DetailInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailInfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _AdminTimelineItem extends StatelessWidget {
  final String title;
  final String timeText;
  final String subtitle;
  final Color dotColor;
  final String? fotoPerbaikanUrl;
  final String fotoLabel;
  final Color fotoLabelColor;
  final bool isLast;

  const _AdminTimelineItem({
    required this.title,
    required this.timeText,
    required this.subtitle,
    required this.dotColor,
    this.fotoPerbaikanUrl,
    this.fotoLabel = 'Bukti Foto Perbaikan:',
    this.fotoLabelColor = AppColors.statusSelesaiText,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(top: 3),
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 2, color: AppColors.border)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    timeText,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textPrimary,
                      height: 1.4,
                    ),
                  ),
                  if (fotoPerbaikanUrl != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      fotoLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: fotoLabelColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        fotoPerbaikanUrl!,
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          height: 80,
                          color: AppColors.statusDrafBg,
                          child: const Center(
                            child: Text('Foto tidak dapat dimuat'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpdateStatusSheet extends StatefulWidget {
  final String targetStatus;
  final void Function(String catatan, String? fotoPath) onSubmit;

  const _UpdateStatusSheet({
    required this.targetStatus,
    required this.onSubmit,
  });

  @override
  State<_UpdateStatusSheet> createState() => _UpdateStatusSheetState();
}

class _UpdateStatusSheetState extends State<_UpdateStatusSheet> {
  final _catatanController = TextEditingController();
  final _picker = ImagePicker();
  String? _fotoPath;
  String? _catatanError;
  String? _fotoError;

  bool get _isSelesai => widget.targetStatus == 'Selesai';

  @override
  void dispose() {
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (picked != null && mounted) {
        setState(() {
          _fotoPath = picked.path;
          _fotoError = null;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _fotoError = 'Gagal mengambil foto: $e';
      });
    }
  }

  void _confirm() {
    final catatan = _catatanController.text.trim();
    final hasValidPhoto = _fotoPath != null && File(_fotoPath!).existsSync();

    String? nextCatatanError;
    String? nextFotoError;

    if (_isSelesai && catatan.isEmpty) {
      nextCatatanError =
          'Catatan perbaikan wajib diisi untuk menyelesaikan laporan.';
    }
    if (_isSelesai && !hasValidPhoto) {
      nextFotoError =
          'Foto bukti perbaikan wajib dilampirkan untuk menyelesaikan laporan.';
    }

    if (nextCatatanError != null || nextFotoError != null) {
      setState(() {
        _catatanError = nextCatatanError;
        _fotoError = nextFotoError;
      });
      return;
    }

    Navigator.pop(context);
    widget.onSubmit(catatan, hasValidPhoto ? _fotoPath : null);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final hasPhoto = _fotoPath != null && File(_fotoPath!).existsSync();

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _isSelesai
                  ? 'Konfirmasi Selesai Perbaikan'
                  : 'Tindak Lanjuti Laporan',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _isSelesai
                  ? 'Tambahkan catatan hasil perbaikan dan wajib lampirkan foto bukti perbaikan sebelum menutup tiket.'
                  : 'Tambahkan catatan penugasan teknisi dan foto kondisi/penanganan (keduanya opsional). Status akan berubah menjadi Diproses.',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _catatanController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: _isSelesai
                    ? 'Catatan Perbaikan (Wajib)'
                    : 'Catatan Admin (Opsional)',
                hintText: _isSelesai
                    ? 'Contoh: Kabel & saluran pembuangan AC sudah dibersihkan dan diuji normal.'
                    : 'Contoh: Tim teknisi listrik sedang memeriksa lokasi.',
                alignLabelWithHint: true,
                errorText: _catatanError,
              ),
              onChanged: (_) {
                if (_catatanError != null) {
                  setState(() => _catatanError = null);
                }
              },
            ),
            const SizedBox(height: 14),
            Text(
              _isSelesai
                  ? 'Foto Bukti Perbaikan (Wajib)'
                  : 'Foto Proses Penanganan (Opsional)',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            if (hasPhoto) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(_fotoPath!),
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 6),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.urgensiTinggiText,
                  ),
                  onPressed: () => setState(() => _fotoPath = null),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Hapus Foto'),
                ),
              ),
            ],
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickPhoto(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt_outlined, size: 18),
                    label: const Text('Kamera'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickPhoto(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_outlined, size: 18),
                    label: const Text('Galeri'),
                  ),
                ),
              ],
            ),
            if (_fotoError != null) ...[
              const SizedBox(height: 6),
              Text(
                _fotoError!,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.urgensiTinggiText,
                ),
              ),
            ],
            const SizedBox(height: 18),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isSelesai
                      ? AppColors.statusSelesaiText
                      : AppColors.statusDiprosesText,
                ),
                onPressed: _confirm,
                child: Text(
                  _isSelesai ? 'Simpan & Tandai Selesai' : 'Ubah ke Diproses',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
