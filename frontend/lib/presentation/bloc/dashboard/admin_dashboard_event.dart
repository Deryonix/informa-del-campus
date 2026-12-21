
import 'package:equatable/equatable.dart';

abstract class AdminDashboardEvent extends Equatable {
  const AdminDashboardEvent();

  @override
  List<Object?> get props => [];
}

class LoadAdminReports extends AdminDashboardEvent {}

class FilterReportStatus extends AdminDashboardEvent {
  final String status;

  const FilterReportStatus(this.status);

  @override
  List<Object?> get props => [status];
}

class FilterReportUrgency extends AdminDashboardEvent {
  final String urgency;

  const FilterReportUrgency(this.urgency);

  @override
  List<Object?> get props => [urgency];
}

class SearchAdminReports extends AdminDashboardEvent {
  final String keyword;

  const SearchAdminReports(this.keyword);

  @override
  List<Object?> get props => [keyword];
}
