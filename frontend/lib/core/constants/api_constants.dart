import 'package:flutter/foundation.dart';

class ApiConstants {
  // Android Emulator gunakan 10.0.2.2; Chrome / Windows gunakan localhost.
  // Jika tes di HP fisik satu Wi-Fi, ganti ke IP laptop, contoh: http://192.168.1.10:3000
  static String get serverUrl {
    if (kIsWeb) return 'http://localhost:3000';
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'http://127.0.0.1:3000';
      default:
        return 'http://localhost:3000';
    }
  }

  static String get baseUrl => '$serverUrl/api';

  static String imageUrl(String? relativePath) {
    if (relativePath == null || relativePath.isEmpty) return '';
    if (relativePath.startsWith('http')) return relativePath;
    return '$serverUrl$relativePath';
  }
}
