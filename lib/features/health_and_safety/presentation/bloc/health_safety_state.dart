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
  FetchNearMissLoaded({
    required this.k1NearMiss,
    required this.k1Threshold,
    required this.k6NearMiss,
    required this.k6Threshold,
  });

  final NearMissEntity k1NearMiss;
  final ThresholdEntity k1Threshold;
  final NearMissEntity k6NearMiss;
  final ThresholdEntity k6Threshold;

  @override
  List<Object> get props => [
        k1NearMiss,
        k1Threshold,
        k6NearMiss,
        k6Threshold,
      ];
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
  
class FetchNearMissDetails extends HealthSafetyState {}

class FetchNearMissDetailsLoading extends FetchNearMissDetails {}

class FetchNearMissDetailsLoaded extends FetchNearMissDetails {
  FetchNearMissDetailsLoaded({required this.nearMissDetails});

  final List<NearMissDetailEntity> nearMissDetails;

  @override
  List<Object> get props => [nearMissDetails];
}

class FetchNearMissDetailsError extends FetchNearMissDetails {
  FetchNearMissDetailsError({required this.message});

  final String message;

  @override
  List<Object> get props => [message];
}

class NearMissDetailsAction extends HealthSafetyState {}

class DetailSliderIndexState extends NearMissDetailsAction {
  DetailSliderIndexState({required this.index});

  final int index;

  @override
  List<Object> get props => [index];
}

class TokenExpiredHealthSafetyState extends HealthSafetyState {}

