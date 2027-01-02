import 'package:equatable/equatable.dart';

enum DashboardUiStatus { initial, loading, loaded }

class LaporanRingkasanDummy extends Equatable {
  final int idLaporan;
  final String kodeTiket;
  final String judulLaporan;
  final String namaGedung;
  final String namaRuangan;
  final String statusLaporan;
  final String tingkatUrgensi;
  final String createdAt;

  const LaporanRingkasanDummy({
    required this.idLaporan,
    required this.kodeTiket,
    required this.judulLaporan,
    required this.namaGedung,
    required this.namaRuangan,
    required this.statusLaporan,
    required this.tingkatUrgensi,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        idLaporan,
        kodeTiket,
        judulLaporan,
        namaGedung,
        namaRuangan,
        statusLaporan,
        tingkatUrgensi,
        createdAt,
      ];
}

class DashboardState extends Equatable {
  final DashboardUiStatus status;
  final int selectedTab;
  final String namaMahasiswa;
  final LaporanRingkasanDummy? laporanTerakhir;

  const DashboardState({
    this.status = DashboardUiStatus.initial,
    this.selectedTab = 0,
    this.namaMahasiswa = 'Ikmal',
    this.laporanTerakhir,
  });

  DashboardState copyWith({
    DashboardUiStatus? status,
    int? selectedTab,
    String? namaMahasiswa,
    LaporanRingkasanDummy? laporanTerakhir,
    bool resetLaporan = false,
  }) {
    return DashboardState(
      status: status ?? this.status,
      selectedTab: selectedTab ?? this.selectedTab,
      namaMahasiswa: namaMahasiswa ?? this.namaMahasiswa,
      laporanTerakhir:
          resetLaporan ? null : (laporanTerakhir ?? this.laporanTerakhir),
    );
  }

  @override
  List<Object?> get props =>
      [status, selectedTab, namaMahasiswa, laporanTerakhir];
}