import 'package:flutter/material.dart';

import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/register_page.dart';
import '../../presentation/pages/auth/splash_page.dart';
import '../../presentation/pages/admin/admin_main_shell.dart';
import '../../presentation/pages/mahasiswa/mahasiswa_main_shell.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String mahasiswaHome = '/mahasiswa';
  static const String adminHome = '/admin';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(builder: (_) => const SplashPage());
      case login:
        final message = settings.arguments is String
            ? settings.arguments as String
            : null;
        return MaterialPageRoute<void>(
          builder: (_) => LoginPage(initialMessage: message),
        );
      case register:
        return MaterialPageRoute<void>(builder: (_) => const RegisterPage());
      case mahasiswaHome:
        return MaterialPageRoute<void>(
          builder: (_) => const MahasiswaMainShell(),
        );
      case adminHome:
        return MaterialPageRoute<void>(
          builder: (_) => const AdminMainShell(),
        );
      default:
        return MaterialPageRoute<void>(builder: (_) => const SplashPage());
    }
  }
}