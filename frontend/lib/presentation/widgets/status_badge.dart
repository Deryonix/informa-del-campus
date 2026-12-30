import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final normalized = status.toLowerCase();
    Color bg = AppColors.statusDrafBg;
    Color fg = AppColors.statusDrafText;
    if (normalized == 'dilaporkan') {
      bg = AppColors.statusDilaporkanBg;
      fg = AppColors.statusDilaporkanText;
    } else if (normalized == 'diproses') {
      bg = AppColors.statusDiprosesBg;
      fg = AppColors.statusDiprosesText;
    } else if (normalized == 'selesai') {
      bg = AppColors.statusSelesaiBg;
      fg = AppColors.statusSelesaiText;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
