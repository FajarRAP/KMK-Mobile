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
import '../../domain/usecases/fetch_hse_thresholds_by_threshold_name_use_case.dart';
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
    required FetchHseThresholdsByThresholdNameUseCase
        fetchHseThresholdsByThresholdNameUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
  })  : _fetchAuditComplianceUseCase = fetchAuditComplianceUseCase,
        _fetchAuditFindingsUseCase = fetchAuditFindingsUseCase,
        _fetchNearMissUseCase = fetchNearMissUseCase,
        _fetchNearMissDetailsUseCase = fetchNearMissDetailsUseCase,
        _fetchHseThresholdsByThresholdNameUseCase =
            fetchHseThresholdsByThresholdNameUseCase,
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
  final FetchHseThresholdsByThresholdNameUseCase
      _fetchHseThresholdsByThresholdNameUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;

  NearMissEntity? _k1NearMiss;
  ThresholdEntity? _k1Threshold;
  NearMissEntity? _k6NearMiss;
  ThresholdEntity? _k6Threshold;

  var startDate = DateTime.now();
  var endDate = DateTime.now();

  Future<void> _fetchNearMiss(
    FetchNearMissEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(FetchNearMissLoading());

    final fetchNearMissParams = FetchNearMissUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final fetchHseThresholdParams = FetchHseThresholdByThresholdsNameParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'HSE',
      thresholdName: 'Nearmiss',
    );

    final (fetchNearMissResult, fetchHseThresholdResult) = await (
      _fetchNearMissUseCase(fetchNearMissParams),
      _fetchHseThresholdsByThresholdNameUseCase(fetchHseThresholdParams)
    ).wait;

    fetchNearMissResult.fold(
      (failure) => emit(FetchNearMissError(failure)),
      (nearMiss) {
        fetchHseThresholdResult.fold(
          (failure) => emit(FetchNearMissError(failure)),
          (threshold) {
            if (event.organizationId == 'K1') {
              _k1NearMiss = nearMiss;
              _k1Threshold = threshold;
            } else if (event.organizationId == 'K6') {
              _k6NearMiss = nearMiss;
              _k6Threshold = threshold;
            }

            if (_k1NearMiss != null && _k6NearMiss != null) {
              emit(FetchNearMissLoaded(
                k1NearMiss: _k1NearMiss!,
                k1Threshold: _k1Threshold!,
                k6NearMiss: _k6NearMiss!,
                k6Threshold: _k6Threshold!,
              ));
            }
          },
        );
      },
    );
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

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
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

    final (thresholdResult, k1Result, k6result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _fetchAuditComplianceUseCase(k1Params),
      _fetchAuditComplianceUseCase(k6Params)
    ).wait;

    final thresholds = thresholdResult.getOrElse(() => []);

    final auditCompliances = <AuditComplianceSummaryEntity>[];
    k1Result.fold(
      (failure) => emit(FetchAuditComplianceError(failure)),
      (auditCompliance) => auditCompliances.add(auditCompliance),
    );
    k6result.fold(
      (failure) => emit(FetchAuditComplianceError(failure)),
      (auditCompliance) => auditCompliances.add(auditCompliance),
    );

    if (auditCompliances.length == 2) {
      emit(FetchAuditComplianceLoaded(auditCompliances, thresholds));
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
