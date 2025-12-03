// ignore_for_file: public_member_api_docs, sort_constructors_first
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

class FetchAuditComplianceDetails extends HealthSafetyState {
  const FetchAuditComplianceDetails();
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

class GetAccidentsByOrganization extends HealthSafetyState {
  const GetAccidentsByOrganization();
}

class GetAccidentsDetails extends HealthSafetyState {
  const GetAccidentsDetails();
}

class GetAccidentsByOrganizationLoading extends GetAccidentsByOrganization {}

class GetAccidentsByOrganizationSuccess extends GetAccidentsByOrganization {
  const GetAccidentsByOrganizationSuccess({required this.combinedDatas});

  final List<(AccidentsSummaryEntity, ThresholdEntity)> combinedDatas;

  @override
  List<Object> get props => [combinedDatas];
}

class GetAccidentsByOrganizationFailure extends GetAccidentsByOrganization {
  GetAccidentsByOrganizationFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class GetAccidentsDetailsLoading extends GetAccidentsDetails {}

class GetAccidentsDetailsSuccess extends GetAccidentsDetails {
  const GetAccidentsDetailsSuccess({
    required this.accidentsDetails,
    required this.threshold,
  });

  final List<AccidentsDetailL2Entity> accidentsDetails;
  final ThresholdEntity threshold;

  @override
  List<Object> get props => [accidentsDetails];
}

class GetAccidentsDetailsFailure extends GetAccidentsDetails {
  GetAccidentsDetailsFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchNearMissLoading extends FetchNearMiss {}

class FetchNearMissLoaded extends FetchNearMiss {
  FetchNearMissLoaded({
    required this.k1NearMiss,
    required this.k1Thresholds,
    required this.k6NearMiss,
    required this.k6Thresholds,
  });

  final NearMissEntity k1NearMiss;
  final List<ThresholdEntity> k1Thresholds;
  final NearMissEntity k6NearMiss;
  final List<ThresholdEntity> k6Thresholds;

  @override
  List<Object> get props => [
        k1NearMiss,
        k1Thresholds,
        k6NearMiss,
        k6Thresholds,
      ];
}

class FetchNearMissError extends FetchNearMiss {
  const FetchNearMissError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchAuditComplianceLoading extends FetchAuditCompliance {}

class FetchAuditComplianceLoaded extends FetchAuditCompliance {
  const FetchAuditComplianceLoaded(this.k1Datas, this.k6Datas);

  final (AuditComplianceSummaryEntity, List<ThresholdEntity>) k1Datas;
  final (AuditComplianceSummaryEntity, List<ThresholdEntity>) k6Datas;

  @override
  List<Object> get props => [k1Datas, k6Datas];
}

class FetchAuditComplianceError extends FetchAuditCompliance {
  const FetchAuditComplianceError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchAuditComplianceDetailsLoading extends FetchAuditComplianceDetails {}

class FetchAuditComplianceDetailsLoaded extends FetchAuditComplianceDetails {
  const FetchAuditComplianceDetailsLoaded(
    this.auditComplianceDetails,
    this.threshold,
  );

  final List<AuditComplianceDetailedEntity> auditComplianceDetails;
  final ThresholdEntity threshold;

  @override
  List<Object> get props => [auditComplianceDetails, threshold];
}

class FetchAuditComplianceDetailsError extends FetchAuditComplianceDetails {
  const FetchAuditComplianceDetailsError(this.failure);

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

  final List<NearMissDetailsEntity> nearMissDetails;

  @override
  List<Object> get props => [nearMissDetails];
}

class FetchNearMissDetailsError extends FetchNearMissDetails {
  const FetchNearMissDetailsError({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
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
