import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/dashboard/dashboard_usecases.dart';
import '../../../domain/usecases/laporan/laporan_usecases.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetMahasiswaDashboardUseCase getMahasiswaDashboardUseCase;
  final GetAdminDashboardUseCase getAdminDashboardUseCase;
  final GetAllDrafUseCase getAllDrafUseCase;

  DashboardBloc({
    required this.getMahasiswaDashboardUseCase,
    required this.getAdminDashboardUseCase,
    required this.getAllDrafUseCase,
  }) : super(const DashboardState()) {
    on<DashboardMahasiswaRequested>(_onMahasiswaRequested);
    on<DashboardAdminRequested>(_onAdminRequested);
  }

  Future<void> _onMahasiswaRequested(
    DashboardMahasiswaRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading));
    try {
      final dashboard = await getMahasiswaDashboardUseCase();
      int countDraf = 0;
      try {
        final drafs = await getAllDrafUseCase();
        countDraf = drafs.length;
      } catch (_) {
        countDraf = state.drafCount;
      }

      emit(
        state.copyWith(
          status: DashboardStatus.loaded,
          summary: dashboard.summary,
          laporanTerbaru: dashboard.laporanTerbaru,
          drafCount: countDraf,
        ),
      );
    } on Failure catch (e) {
      emit(state.copyWith(status: DashboardStatus.error, message: e.message));
    } catch (e) {
      emit(
        state.copyWith(
          status: DashboardStatus.error,
          message: 'Gagal memuat dashboard: $e',
        ),
      );
    }
  }

  Future<void> _onAdminRequested(
    DashboardAdminRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading));
    try {
      final dashboard = await getAdminDashboardUseCase();
      emit(
        state.copyWith(
          status: DashboardStatus.loaded,
          summary: dashboard.summary,
          laporanTerbaru: dashboard.laporanTerbaru,
        ),
      );
    } on Failure catch (e) {
      emit(state.copyWith(status: DashboardStatus.error, message: e.message));
    } catch (e) {
      emit(
        state.copyWith(
          status: DashboardStatus.error,
          message: 'Gagal memuat dashboard admin: $e',
        ),
      );
    }
  }
}
