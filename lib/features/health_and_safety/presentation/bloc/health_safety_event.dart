part of 'health_safety_bloc.dart';

sealed class HealthSafetyEvent extends Equatable {
  const HealthSafetyEvent();

  @override
  List<Object> get props => [];
}

class FetchNearMissEvent extends HealthSafetyEvent {
  const FetchNearMissEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  FetchNearMissEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchNearMissEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

class FetchAuditComplianceEvent extends HealthSafetyEvent {
  const FetchAuditComplianceEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  FetchAuditComplianceEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchAuditComplianceEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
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

class TokenExpiredEvent extends HealthSafetyEvent {}
