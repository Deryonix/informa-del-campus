import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/dashboard/get_admin_reports.dart';
import 'admin_dashboard_event.dart';
import 'admin_dashboard_state.dart';

class AdminDashboardBloc
    extends Bloc<AdminDashboardEvent, AdminDashboardState> {
  final GetAdminReports getAdminReports;

  AdminDashboardBloc({required this.getAdminReports})
    : super(AdminDashboardInitial()) {
    on<LoadAdminReports>(_onLoadReports);
    on<FilterReportStatus>(_onFilterStatus);
    on<FilterReportUrgency>(_onFilterUrgency);
    on<SearchAdminReports>(_onSearchReports);
  }

  Future<void> _onLoadReports(
    LoadAdminReports event,
    Emitter<AdminDashboardState> emit,
  ) async {
    emit(AdminDashboardLoading());

    try {
      final reports = await getAdminReports();

      emit(AdminDashboardLoaded(allReports: reports, filteredReports: reports));
    } catch (e) {
      emit(AdminDashboardError(e.toString()));
    }
  }

  void _onFilterStatus(
    FilterReportStatus event,
    Emitter<AdminDashboardState> emit,
  ) {
    if (state is! AdminDashboardLoaded) return;

    final current = state as AdminDashboardLoaded;

    _applyFilter(current, emit, status: event.status);
  }

  void _onFilterUrgency(
    FilterReportUrgency event,
    Emitter<AdminDashboardState> emit,
  ) {
    if (state is! AdminDashboardLoaded) return;

    final current = state as AdminDashboardLoaded;

    _applyFilter(current, emit, urgency: event.urgency);
  }

  void _onSearchReports(
    SearchAdminReports event,
    Emitter<AdminDashboardState> emit,
  ) {
    if (state is! AdminDashboardLoaded) return;

    final current = state as AdminDashboardLoaded;

    _applyFilter(current, emit, keyword: event.keyword);
  }

  void _applyFilter(
    AdminDashboardLoaded current,
    Emitter<AdminDashboardState> emit, {
    String? status,
    String? urgency,
    String? keyword,
  }) {
    final selectedStatus = status ?? current.selectedStatus;
    final selectedUrgency = urgency ?? current.selectedUrgency;
    final searchKeyword = keyword ?? current.keyword;

    final filtered = current.allReports.where((report) {
      final matchStatus =
          selectedStatus == 'Semua' || report.status == selectedStatus;

      final matchUrgency =
          selectedUrgency == 'Semua' || report.urgency == selectedUrgency;

      final query = searchKeyword.toLowerCase();

      final matchKeyword =
          query.isEmpty ||
          report.title.toLowerCase().contains(query) ||
          report.id.toLowerCase().contains(query) ||
          report.location.toLowerCase().contains(query);

      return matchStatus && matchUrgency && matchKeyword;
    }).toList();

    emit(
      current.copyWith(
        filteredReports: filtered,
        selectedStatus: selectedStatus,
        selectedUrgency: selectedUrgency,
        keyword: searchKeyword,
      ),
    );
  }
}
