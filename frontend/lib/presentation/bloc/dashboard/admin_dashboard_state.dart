
import 'package:equatable/equatable.dart';
import '../../../domain/entities/admin_report.dart';

abstract class AdminDashboardState extends Equatable {
  const AdminDashboardState();

  @override
  List<Object?> get props => [];
}

class AdminDashboardInitial extends AdminDashboardState {}

class AdminDashboardLoading extends AdminDashboardState {}

class AdminDashboardLoaded extends AdminDashboardState {
  final List<AdminReport> allReports;
  final List<AdminReport> filteredReports;
  final String selectedStatus;
  final String selectedUrgency;
  final String keyword;

  const AdminDashboardLoaded({
    required this.allReports,
    required this.filteredReports,
    this.selectedStatus = 'Semua',
    this.selectedUrgency = 'Semua',
    this.keyword = '',
  });

  @override
  List<Object?> get props => [
        allReports,
        filteredReports,
        selectedStatus,
        selectedUrgency,
        keyword,
      ];

  AdminDashboardLoaded copyWith({
    List<AdminReport>? filteredReports,
    String? selectedStatus,
    String? selectedUrgency,
    String? keyword,
  }) {
    return AdminDashboardLoaded(
      allReports: allReports,
      filteredReports: filteredReports ?? this.filteredReports,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      selectedUrgency: selectedUrgency ?? this.selectedUrgency,
      keyword: keyword ?? this.keyword,
    );
  }
}

class AdminDashboardError extends AdminDashboardState {
  final String message;

  const AdminDashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
