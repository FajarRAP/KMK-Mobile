part of 'health_safety_bloc.dart';

sealed class HealthSafetyState extends Equatable {
  const HealthSafetyState();

  @override
  List<Object> get props => [];
}

final class HealthSafetyInitial extends HealthSafetyState {}

class FetchAuditCompliance extends HealthSafetyState {
  const FetchAuditCompliance();
}

class FetchAuditFindings extends HealthSafetyState {
  const FetchAuditFindings();
}

class FetchNearMiss extends HealthSafetyState {
  const FetchNearMiss();
}

class FetchNearMissDetails extends HealthSafetyState {
  const FetchNearMissDetails();
}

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
  const FetchAuditComplianceLoaded(
      this.auditComplianceSummaries, this.thresholds);

  final List<AuditComplianceSummaryEntity> auditComplianceSummaries;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [auditComplianceSummaries, thresholds];
}

class FetchAuditComplianceError extends FetchAuditCompliance {
  const FetchAuditComplianceError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchAuditFindingsLoading extends FetchAuditFindings {
  const FetchAuditFindingsLoading();
}

class FetchAuditFindingsLoaded extends FetchAuditFindings {
  const FetchAuditFindingsLoaded(this.auditFindings);

  final List<AuditFindingEntity> auditFindings;

  @override
  List<Object> get props => [auditFindings];
}

class FetchAuditFindingsError extends FetchAuditFindings {
  const FetchAuditFindingsError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchNearMissDetailsLoading extends FetchNearMissDetails {}

class FetchNearMissDetailsLoaded extends FetchNearMissDetails {
  const FetchNearMissDetailsLoaded({required this.nearMissDetails});

  final List<NearMissDetailEntity> nearMissDetails;

  @override
  List<Object> get props => [nearMissDetails];
}

class FetchNearMissDetailsError extends FetchNearMissDetails {
  const FetchNearMissDetailsError({required this.message});

  final String message;

  @override
  List<Object> get props => [message];
}

class NearMissDetailsAction extends HealthSafetyState {
  const NearMissDetailsAction();
}

class DetailSliderIndexState extends NearMissDetailsAction {
  const DetailSliderIndexState({required this.index});

  final int index;

  @override
  List<Object> get props => [index];
}
