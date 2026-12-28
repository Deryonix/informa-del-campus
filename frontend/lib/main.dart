import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'core/theme/app_theme.dart';
import 'core/routes/app_router.dart';

import 'data/datasources/remote/auth_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';

import 'domain/usecases/login.dart';
import 'domain/usecases/register.dart';

import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/pages/login_page.dart';
import 'presentation/pages/register_page.dart';

void main() {
  final dataSource = AuthRemoteDataSource(http.Client());

  final repository = AuthRepositoryImpl(dataSource);

  runApp(
    BlocProvider(
      create: (_) => AuthBloc(
        loginUseCase: Login(repository),
        registerUseCase: Register(repository),
      ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Informa Del Campus',
      theme: AppTheme.theme,
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (context) => const LoginPage(),

        AppRoutes.register: (context) => const RegisterPage(),

        // Ganti dengan halaman dashboard anggota kelompok.
        AppRoutes.mahasiswa: (context) =>
            const Scaffold(body: Center(child: Text('Dashboard Mahasiswa'))),

        AppRoutes.admin: (context) =>
            const Scaffold(body: Center(child: Text('Dashboard Admin'))),
      },
    );
  }
}
