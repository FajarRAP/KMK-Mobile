part of 'manufacturing_bloc.dart';

sealed class ManufacturingEvent extends Equatable {
  const ManufacturingEvent();

  @override
  List<Object?> get props => [];
}

final class GetProductionByOrganizationEvent extends ManufacturingEvent {
  const GetProductionByOrganizationEvent({
    required this.startDate,
    required this.endDate,
  });

  GetProductionByOrganizationEvent copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetProductionByOrganizationEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object?> get props => [startDate, endDate];
}

final class GetProductionByBuildingEvent extends ManufacturingEvent {
  const GetProductionByBuildingEvent({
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

  final String organizationId;
  final String building;
  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object?> get props => [organizationId, building, startDate, endDate];
}

final class GetSettingRatioByOrganizationEvent extends ManufacturingEvent {
  const GetSettingRatioByOrganizationEvent({
    required this.startDate,
    required this.endDate,
  });

  GetSettingRatioByOrganizationEvent copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetSettingRatioByOrganizationEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object?> get props => [startDate, endDate];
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

  @override
  List<Object?> get props => [organizationId, startDate, endDate, building];
}

final class GetCostBudgetByOrganizationEvent extends ManufacturingEvent {
  GetCostBudgetByOrganizationEvent({
    required this.startDate,
    required this.endDate,
  });

  final DateTime startDate;
  final DateTime endDate;

  GetCostBudgetByOrganizationEvent copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetCostBudgetByOrganizationEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  List<Object?> get props => [startDate, endDate];
}

final class GetCostBudgetByCategoryEvent extends ManufacturingEvent {
  GetCostBudgetByCategoryEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.category,
  });

  final String organizationId;
  final String category;
  final DateTime startDate;
  final DateTime endDate;

  GetCostBudgetByCategoryEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
    String? category,
  }) {
    return GetCostBudgetByCategoryEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      category: category ?? this.category,
    );
  }

  @override
  List<Object?> get props => [organizationId, startDate, endDate, category];
}
