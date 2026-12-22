import 'package:equatable/equatable.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class LoadDashboardDummyEvent extends DashboardEvent {
  final bool pakaiDataContoh;
  const LoadDashboardDummyEvent({this.pakaiDataContoh = false});

  @override
  List<Object?> get props => [pakaiDataContoh];
}

class ChangeDashboardTabEvent extends DashboardEvent {
  final int index;
  const ChangeDashboardTabEvent(this.index);

  @override
  List<Object?> get props => [index];
}