import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error/failures.dart';
import '../../../domain/usecases/management_laporan/management_laporan_usecases.dart';
import 'management_laporan_event.dart';
import 'management_laporan_state.dart';

class ManagementLaporanBloc
    extends Bloc<ManagementLaporanEvent, ManagementLaporanState> {
  final GetAdminLaporanUseCase getAdminLaporanUseCase;
  final GetAdminLaporanDetailUseCase getAdminLaporanDetailUseCase;
  final UpdateStatusLaporanUseCase updateStatusLaporanUseCase;

  ManagementLaporanBloc({
    required this.getAdminLaporanUseCase,
    required this.getAdminLaporanDetailUseCase,
    required this.updateStatusLaporanUseCase,
  }) : super(const ManagementLaporanState()) {
    on<ManagementLaporanListRequested>(_onListRequested);
    on<ManagementLaporanDetailRequested>(_onDetailRequested);
    on<ManagementStatusUpdated>(_onStatusUpdated);
  }

  Future<void> _onListRequested(
    ManagementLaporanListRequested event,
    Emitter<ManagementLaporanState> emit,
  ) async {
    emit(
      state.copyWith(
        status: ManagementStatus.loading,
        activeStatusFilter: event.statusFilter,
        activeUrgensiFilter: event.urgensiFilter,
        searchQuery: event.searchQuery,
      ),
    );
    try {
      final list = await getAdminLaporanUseCase(
        status: event.statusFilter,
        urgensi: event.urgensiFilter,
        search: event.searchQuery,
      );
      emit(
        state.copyWith(
          status: ManagementStatus.loaded,
          activeStatusFilter: event.statusFilter,
          activeUrgensiFilter: event.urgensiFilter,
          searchQuery: event.searchQuery,
          laporanList: list,
        ),
      );
    } on Failure catch (e) {
      emit(state.copyWith(status: ManagementStatus.error, message: e.message));
    } catch (e) {
      emit(
        state.copyWith(
          status: ManagementStatus.error,
          message: 'Gagal memuat daftar laporan admin: $e',
        ),
      );
    }
  }

  Future<void> _onDetailRequested(
    ManagementLaporanDetailRequested event,
    Emitter<ManagementLaporanState> emit,
  ) async {
    emit(state.copyWith(status: ManagementStatus.loading));
    try {
      final detail = await getAdminLaporanDetailUseCase(event.idLaporan);
      emit(
        state.copyWith(status: ManagementStatus.loaded, detailLaporan: detail),
      );
    } on Failure catch (e) {
      emit(state.copyWith(status: ManagementStatus.error, message: e.message));
    } catch (e) {
      emit(
        state.copyWith(
          status: ManagementStatus.error,
          message: 'Gagal memuat detail laporan: $e',
        ),
      );
    }
  }

  Future<void> _onStatusUpdated(
    ManagementStatusUpdated event,
    Emitter<ManagementLaporanState> emit,
  ) async {
    emit(state.copyWith(status: ManagementStatus.updating));
    try {
      await updateStatusLaporanUseCase(
        idLaporan: event.idLaporan,
        statusBaru: event.statusBaru,
        catatanAdmin: event.catatanAdmin,
        fotoPerbaikanPath: event.fotoPerbaikanPath,
      );

      final updatedDetail = await getAdminLaporanDetailUseCase(event.idLaporan);

      emit(
        state.copyWith(
          status: ManagementStatus.actionSuccess,
          detailLaporan: updatedDetail,
          message: 'Status laporan diperbarui menjadi "${event.statusBaru}".',
        ),
      );
    } on Failure catch (e) {
      emit(state.copyWith(status: ManagementStatus.error, message: e.message));
    } catch (e) {
      emit(
        state.copyWith(
          status: ManagementStatus.error,
          message: 'Gagal memperbarui status: $e',
        ),
      );
    }
  }
}
