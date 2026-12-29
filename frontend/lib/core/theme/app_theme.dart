
import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFF1749CC);
  static const navy = Color(0xFF142B59);
  static const background = Color(0xFFF3F6FC);

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: navy,
      elevation: 0,
    ),
  );
}
