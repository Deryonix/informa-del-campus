import 'package:flutter_bloc/flutter_bloc.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(const DashboardState()) {
    on<LoadDashboardDummyEvent>(_onLoadDummy);
    on<ChangeDashboardTabEvent>((event, emit) {
      emit(state.copyWith(selectedTab: event.index));
    });
  }

  Future<void> _onLoadDummy(
    LoadDashboardDummyEvent event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardUiStatus.loading));
    await Future.delayed(const Duration(milliseconds: 250));

    emit(
      state.copyWith(
        status: DashboardUiStatus.loaded,
        namaMahasiswa: 'Ikmal',
        resetLaporan: !event.pakaiDataContoh,
        laporanTerakhir: event.pakaiDataContoh
            ? const LaporanRingkasanDummy(
                idLaporan: 43,
                kodeTiket: '#KC-043',
                judulLaporan: 'AC Lab 2 meneteskan air',
                namaGedung: 'Gedung Utama',
                namaRuangan: 'Lab 2',
                statusLaporan: 'Selesai',
                tingkatUrgensi: 'Tinggi',
                createdAt: '18 Jun 2025 · 09.42',
              )
            : null,
      ),
    );
  }
}