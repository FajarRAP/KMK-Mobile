import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';

part 'health_safety_event.dart';
part 'health_safety_state.dart';

class HealthSafetyBloc extends Bloc<HealthSafetyEvent, HealthSafetyState> {
  HealthSafetyBloc({
    required FetchAuditComplianceUseCase fetchAuditComplianceUseCase,
    required FetchAuditFindingsUseCase fetchAuditFindingsUseCase,
    required FetchNearMissUseCase fetchNearMissUseCase,
    required FetchNearMissDetailsUseCase fetchNearMissDetailsUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
  })  : _fetchAuditComplianceUseCase = fetchAuditComplianceUseCase,
        _fetchAuditFindingsUseCase = fetchAuditFindingsUseCase,
        _fetchNearMissUseCase = fetchNearMissUseCase,
        _fetchNearMissDetailsUseCase = fetchNearMissDetailsUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        super(HealthSafetyInitial()) {
    on<FetchNearMissEvent>(_fetchNearMiss);
    on<FetchNearMissDetailsEvent>(_fetchNearMissDetails);
    on<FetchAuditComplianceEvent>(_fetchAuditComplianceSummary);
    on<FetchAuditFindingsEvent>(_fetchAuditFindings);
    on<UpdateNearMissDetailSliderIndex>(_updateNearMissDetailSliderIndex);
  }

  final FetchAuditComplianceUseCase _fetchAuditComplianceUseCase;
  final FetchAuditFindingsUseCase _fetchAuditFindingsUseCase;
  final FetchNearMissUseCase _fetchNearMissUseCase;
  final FetchNearMissDetailsUseCase _fetchNearMissDetailsUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;

  Future<void> _fetchNearMiss(
    FetchNearMissEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(FetchNearMissLoading());

    final k1ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k1Params = FetchNearMissUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6Params = FetchNearMissUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final (k1Threshold, k6Threshold, k1Result, k6Result) = await (
      _getThresholdByCategoryUseCase(k1ThresholdParams),
      _getThresholdByCategoryUseCase(k6ThresholdParams),
      _fetchNearMissUseCase(k1Params),
      _fetchNearMissUseCase(k6Params),
    ).wait;

    final thresholds = [
      k1Threshold.getOrElse(() => []),
      k6Threshold.getOrElse(() => [])
    ];
    final nearMisses = <NearMissEntity>[];

    k1Result.fold(
      (failure) => emit(FetchNearMissError(failure)),
      (nearMiss) => nearMisses.add(nearMiss),
    );
    k6Result.fold(
      (failure) => emit(FetchNearMissError(failure)),
      (nearMiss) => nearMisses.add(nearMiss),
    );

    bool _condition(ThresholdEntity e) => e.thresholdName == 'Nearmiss';

    if (nearMisses.length == 2) {
      emit(FetchNearMissLoaded(
          k1NearMiss: nearMisses.first,
          k1Threshold: thresholds.first.singleWhere(_condition),
          k6NearMiss: nearMisses.last,
          k6Threshold: thresholds.last.singleWhere(_condition)));
    }
  }

  Future<void> _fetchNearMissDetails(
    FetchNearMissDetailsEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(FetchNearMissDetailsLoading());

    final params = FetchNearMissDetailsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      location: event.location,
    );

    final result = await _fetchNearMissDetailsUseCase(params);

    result.fold(
      (failure) => emit(FetchNearMissDetailsError(message: failure.message)),
      (nearMissDetails) {
        emit(FetchNearMissDetailsLoaded(nearMissDetails: nearMissDetails));
      },
    );
  }

  FutureOr<void> _fetchAuditComplianceSummary(
      FetchAuditComplianceEvent event, Emitter<HealthSafetyState> emit) async {
    emit(FetchAuditComplianceLoading());

    final k1ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k1Params = FetchAuditComplianceUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6Params = FetchAuditComplianceUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final (k1ThresholdsResult, k6ThresholdsResult, k1Result, k6Result) = await (
      _getThresholdByCategoryUseCase(k1ThresholdParams),
      _getThresholdByCategoryUseCase(k6ThresholdParams),
      _fetchAuditComplianceUseCase(k1Params),
      _fetchAuditComplianceUseCase(k6Params)
    ).wait;

    final k1Thresholds = k1ThresholdsResult.getOrElse(() => []);
    final k6Thresholds = k6ThresholdsResult.getOrElse(() => []);

    final auditCompliances = <AuditComplianceSummaryEntity>[];
    k1Result.fold(
      (failure) => emit(FetchAuditComplianceError(failure)),
      (auditCompliance) => auditCompliances.add(auditCompliance),
    );
    k6Result.fold(
      (failure) => emit(FetchAuditComplianceError(failure)),
      (auditCompliance) => auditCompliances.add(auditCompliance),
    );

    if (auditCompliances.length == 2) {
      emit(FetchAuditComplianceLoaded(
        (auditCompliances.first, k1Thresholds),
        (auditCompliances.last, k6Thresholds),
      ));
    } else {
      emit(const FetchAuditComplianceError(
          Failure(message: 'Unknown error occured')));
    }
  }

  FutureOr<void> _fetchAuditFindings(
      FetchAuditFindingsEvent event, Emitter<HealthSafetyState> emit) async {
    emit(const FetchAuditFindingsLoading());

    final params = FetchAuditFindingsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final result = await _fetchAuditFindingsUseCase(params);

    result.fold(
      (failure) => emit(FetchAuditFindingsError(failure)),
      (auditFindings) => emit(FetchAuditFindingsLoaded(auditFindings)),
    );
  }

  FutureOr<void> _updateNearMissDetailSliderIndex(
    UpdateNearMissDetailSliderIndex event,
    Emitter<HealthSafetyState> emit,
  ) {
    emit(DetailSliderIndexState(index: event.newIndex));
  }
}
