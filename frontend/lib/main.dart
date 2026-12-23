import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/dashboard_admin_repository_impl.dart';
import 'domain/usecases/dashboard/get_admin_reports.dart';
import 'presentation/bloc/dashboard/admin_dashboard_bloc.dart';
import 'presentation/bloc/dashboard/admin_dashboard_event.dart';
import 'presentation/pages/admin/dashboard_admin_pages.dart';

void main() {
  final repository = DashboardAdminRepositoryImpl();
  final getAdminReports = GetAdminReports(repository);

  runApp(
    BlocProvider(
      create: (context) =>
          AdminDashboardBloc(getAdminReports: getAdminReports)
            ..add(LoadAdminReports()),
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
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2456D9)),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        fontFamily: 'Roboto',
      ),
      home: const DashboardAdminPages(),
    );
  }
}
