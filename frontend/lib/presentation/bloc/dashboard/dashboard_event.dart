  import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class DashboardMahasiswaRequested extends DashboardEvent {
  const DashboardMahasiswaRequested();
}

class DashboardAdminRequested extends DashboardEvent {
  const DashboardAdminRequested();
}
