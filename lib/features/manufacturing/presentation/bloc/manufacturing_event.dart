part of 'manufacturing_bloc.dart';

sealed class ManufacturingEvent {
  const ManufacturingEvent();
}

final class GetProductionByOrganizationEvent extends ManufacturingEvent {
  final String organizationId;
  final DateTime startDate, endDate;

  GetProductionByOrganizationEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  GetProductionByOrganizationEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetProductionByOrganizationEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }
}

final class GetProductionByBuildingEvent extends ManufacturingEvent {
  final String organizationId, building;
  final DateTime startDate, endDate;

  GetProductionByBuildingEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.building,
  });

  GetProductionByBuildingEvent copyWith({
    String? organizationId,
    String? building,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetProductionByBuildingEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      building: building ?? this.building,
    );
  }
}

final class GetSettingRatioByOrganizationEvent extends ManufacturingEvent {
  const GetSettingRatioByOrganizationEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  GetSettingRatioByOrganizationEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetSettingRatioByOrganizationEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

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

  GetSettingRatioByBuildingEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
    String? building,
  }) {
    return GetSettingRatioByBuildingEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      building: building ?? this.building,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
  final String building;
}

class TokenExpiredEvent extends ManufacturingEvent {}
