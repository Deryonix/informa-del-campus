import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/presentation/pages/profil/profile_page.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/routes/app_router.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/dashboard/dashboard_bloc.dart';
import '../../bloc/dashboard/dashboard_event.dart';
import '../../bloc/laporan/laporan_bloc.dart';
import '../../bloc/laporan/laporan_event.dart';
import '../../bloc/riwayat/riwayat_bloc.dart';
import '../../bloc/riwayat/riwayat_event.dart';
import '../laporan/draf_list_page.dart';

import '../riwayat/riwayat_list_page.dart';
import 'mahasiswa_home_page.dart';

class MahasiswaMainShell extends StatelessWidget {
  const MahasiswaMainShell({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DashboardBloc>(create: (_) => sl<DashboardBloc>()),
        BlocProvider<RiwayatBloc>(create: (_) => sl<RiwayatBloc>()),
        BlocProvider<LaporanBloc>(create: (_) => sl<LaporanBloc>()),
      ],
      child: const _MahasiswaShellView(),
    );
  }
}

class _MahasiswaShellView extends StatefulWidget {
  const _MahasiswaShellView();

  @override
  State<_MahasiswaShellView> createState() => _MahasiswaShellViewState();
}

class _MahasiswaShellViewState extends State<_MahasiswaShellView> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    setState(() => _currentIndex = index);

    if (index == 0) {
      context.read<DashboardBloc>().add(const DashboardMahasiswaRequested());
    } else if (index == 1) {
      final activeFilter = context.read<RiwayatBloc>().state.activeFilter;
      context.read<RiwayatBloc>().add(
        RiwayatListRequested(statusFilter: activeFilter),
      );
    } else if (index == 2) {
      context.read<LaporanBloc>().add(const LaporanDrafListRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (ModalRoute.of(context)?.isCurrent != true) return;
        if (state is AuthUnauthenticated) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRouter.login,
            (route) => false,
          );
        }
      },
      child: PopScope(
        canPop: _currentIndex == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && _currentIndex != 0) {
            _selectTab(0);
          }
        },
        child: Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: [
              MahasiswaHomePage(
                handleAuthRedirect: false,
                onOpenRiwayat: () => _selectTab(1),
                onOpenDraf: () => _selectTab(2),
              ),
              const RiwayatListPage(),
              const DrafListPage(),
              const ProfilePage(isAdmin: false, handleAuthRedirect: false),
            ],
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: NavigationBarTheme(
              data: NavigationBarThemeData(
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  final isSelected = states.contains(WidgetState.selected);
                  return TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  );
                }),
              ),
              child: NavigationBar(
                backgroundColor: AppColors.surface,
                indicatorColor: AppColors.primaryLight,
                selectedIndex: _currentIndex,
                onDestinationSelected: _selectTab,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(
                      Icons.home_outlined,
                      color: AppColors.textSecondary,
                    ),
                    selectedIcon: Icon(Icons.home, color: AppColors.primary),
                    label: 'Beranda',
                  ),
                  NavigationDestination(
                    icon: Icon(
                      Icons.history_outlined,
                      color: AppColors.textSecondary,
                    ),
                    selectedIcon: Icon(Icons.history, color: AppColors.primary),
                    label: 'Riwayat',
                  ),
                  NavigationDestination(
                    icon: Icon(
                      Icons.drafts_outlined,
                      color: AppColors.textSecondary,
                    ),
                    selectedIcon: Icon(Icons.drafts, color: AppColors.primary),
                    label: 'Draf',
                  ),
                  NavigationDestination(
                    icon: Icon(
                      Icons.person_outline,
                      color: AppColors.textSecondary,
                    ),
                    selectedIcon: Icon(Icons.person, color: AppColors.primary),
                    label: 'Profil',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
