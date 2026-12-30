import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class UrgensiBadge extends StatelessWidget {
  final String tingkat;

  const UrgensiBadge({super.key, required this.tingkat});

  @override
  Widget build(BuildContext context) {
    final normalized = tingkat.toLowerCase();
    Color bg = AppColors.urgensiRendahBg;
    Color fg = AppColors.urgensiRendahText;
    if (normalized == 'tinggi') {
      bg = AppColors.urgensiTinggiBg;
      fg = AppColors.urgensiTinggiText;
    } else if (normalized == 'sedang') {
      bg = AppColors.urgensiSedangBg;
      fg = AppColors.urgensiSedangText;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Urgensi $tingkat',
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
