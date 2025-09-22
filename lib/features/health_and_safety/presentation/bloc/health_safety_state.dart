part of 'health_safety_bloc.dart';

sealed class HealthSafetyState extends Equatable {
  const HealthSafetyState();

  @override
  List<Object> get props => [];
}

final class HealthSafetyInitial extends HealthSafetyState {}

class FetchAuditCompliance extends HealthSafetyState {}

class FetchAuditFindings extends HealthSafetyState {}

class FetchNearMiss extends HealthSafetyState {}

class FetchNearMissLoading extends FetchNearMiss {}

class FetchNearMissLoaded extends FetchNearMiss {
  FetchNearMissLoaded(this.nearMisses);

  final List<NearMissEntity> nearMisses;

  @override
  List<Object> get props => [nearMisses];
}

class FetchNearMissError extends FetchNearMiss {
  FetchNearMissError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchAuditComplianceLoading extends FetchAuditCompliance {}

class FetchAuditComplianceLoaded extends FetchAuditCompliance {
  FetchAuditComplianceLoaded(this.auditComplianceSummaries);

  final List<AuditComplianceSummaryEntity> auditComplianceSummaries;

  @override
  List<Object> get props => [auditComplianceSummaries];
}

class FetchAuditComplianceError extends FetchAuditCompliance {
  FetchAuditComplianceError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchAuditFindingsLoading extends FetchAuditFindings {}

class FetchAuditFindingsLoaded extends FetchAuditFindings {
  FetchAuditFindingsLoaded(this.auditFindings);

  final List<AuditFindingEntity> auditFindings;

  @override
  List<Object> get props => [auditFindings];
}

class FetchAuditFindingsError extends FetchAuditFindings {
  FetchAuditFindingsError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class TokenExpiredHealthSafetyState extends HealthSafetyState {}
