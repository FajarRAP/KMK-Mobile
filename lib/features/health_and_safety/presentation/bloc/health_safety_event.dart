part of 'health_safety_bloc.dart';

sealed class HealthSafetyEvent extends Equatable {
  const HealthSafetyEvent();

  @override
  List<Object> get props => [];
}

class FetchNearMissEvent extends HealthSafetyEvent {
  const FetchNearMissEvent({required this.startDate, required this.endDate});

  FetchNearMissEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchNearMissEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final DateTime startDate;
  final DateTime endDate;
}

class FetchAuditComplianceEvent extends HealthSafetyEvent {
  const FetchAuditComplianceEvent({
    required this.startDate,
    required this.endDate,
  });

  FetchAuditComplianceEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchAuditComplianceEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final DateTime startDate;
  final DateTime endDate;
}

class FetchAuditComplianceDetailsEvent extends HealthSafetyEvent {
  FetchAuditComplianceDetailsEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.category,
    required this.indexName,
  });

  FetchAuditComplianceDetailsEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
    String? category,
    String? name,
  }) {
    return FetchAuditComplianceDetailsEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      category: category ?? this.category,
      indexName: name ?? this.indexName,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
  final String category;
  final String indexName;

  @override
  List<Object> get props => [
    organizationId,
    startDate,
    endDate,
    category,
    indexName,
  ];
}

class FetchNearMissDetailsEvent extends HealthSafetyEvent {
  FetchNearMissDetailsEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.location,
  });

  FetchNearMissDetailsEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
    String? location,
  }) {
    return FetchNearMissDetailsEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      location: location ?? this.location,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
}

class FetchAuditFindingsEvent extends HealthSafetyEvent {
  const FetchAuditFindingsEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  FetchAuditFindingsEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchAuditFindingsEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

class UpdateNearMissDetailSliderIndex extends HealthSafetyEvent {
  UpdateNearMissDetailSliderIndex({required this.newIndex});

  final int newIndex;
}

final class GetAccidentsByOrganizationEvent extends HealthSafetyEvent {
  GetAccidentsByOrganizationEvent({
    required this.startDate,
    required this.endDate,
  });

  final DateTime startDate, endDate;

  GetAccidentsByOrganizationEvent copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return GetAccidentsByOrganizationEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }
}

final class GetAccidentsDetailsEvent extends HealthSafetyEvent {
  GetAccidentsDetailsEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.location,
  });

  final String organizationId, location;
  final DateTime startDate, endDate;

  GetAccidentsDetailsEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
    String? location,
  }) {
    return GetAccidentsDetailsEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      location: location ?? this.location,
    );
  }
}
