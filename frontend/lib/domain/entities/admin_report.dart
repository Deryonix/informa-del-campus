import 'package:equatable/equatable.dart';

class AdminReport extends Equatable {
  final String id;
  final String title;
  final String reporterName;
  final String reporterNpm;
  final String location;
  final DateTime createdAt;
  final String status;
  final String urgency;
  final String technicianDivision;

  const AdminReport({
    required this.id,
    required this.title,
    required this.reporterName,
    required this.reporterNpm,
    required this.location,
    required this.createdAt,
    required this.status,
    required this.urgency,
    required this.technicianDivision,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        reporterName,
        reporterNpm,
        location,
        createdAt,
        status,
        urgency,
        technicianDivision,
      ];
}
