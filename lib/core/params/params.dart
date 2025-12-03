import 'package:equatable/equatable.dart';

class NoParams {}

class BaseParams extends Equatable {
  const BaseParams({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object?> get props => [organizationId, startDate, endDate];
}
