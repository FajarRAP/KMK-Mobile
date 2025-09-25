part of 'manufacturing_bloc.dart';

sealed class ManufacturingEvent {
  const ManufacturingEvent();
}

final class GetSettingRatioByOrganizationEvent extends ManufacturingEvent {
  const GetSettingRatioByOrganizationEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

final class GetSettingRatioByBuildingEvent extends ManufacturingEvent {
  const GetSettingRatioByBuildingEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.building,
  });

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
  final String building;
}

class TokenExpiredEvent extends ManufacturingEvent {}
