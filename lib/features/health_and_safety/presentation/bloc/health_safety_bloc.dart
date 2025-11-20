import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import '../../domain/entities/accidents_details/accidents_detail_entity.dart';
import '../../domain/entities/audit_compliance_detailed_entity.dart';
import '../../domain/entities/audit_compliance_summary_entity.dart';
import '../../domain/entities/audit_finding_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/entities/near_miss_details/near_miss_detail_entity.dart';
import '../../domain/usecases/fetch_audit_compliance_details_use_case.dart';
import '../../domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../domain/usecases/fetch_audit_findings_use_case.dart';
import '../../domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../../domain/usecases/get_accidents_by_organization_use_case.dart';
import '../../domain/usecases/get_accidents_details_use_case.dart';

part 'health_safety_event.dart';
part 'health_safety_state.dart';

class HealthSafetyBloc extends Bloc<HealthSafetyEvent, HealthSafetyState> {
  HealthSafetyBloc({
    required FetchAuditComplianceUseCase fetchAuditComplianceUseCase,
    required FetchAuditComplianceDetailsUseCase
    fetchAuditComplianceDetailsUseCase,
    required FetchAuditFindingsUseCase fetchAuditFindingsUseCase,
    required FetchNearMissUseCase fetchNearMissUseCase,
    required FetchNearMissDetailsUseCase fetchNearMissDetailsUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
    required GetAccidentsByOrganizationUseCase
    getAccidentsByOrganizationUseCase,
    required GetAccidentsDetailsUseCase getAccidentsDetailsUseCase,
    required this.organizationIds,
  }) : _fetchAuditComplianceUseCase = fetchAuditComplianceUseCase,
       _fetchAuditComplianceDetailsUseCase = fetchAuditComplianceDetailsUseCase,
       _fetchAuditFindingsUseCase = fetchAuditFindingsUseCase,
       _fetchNearMissUseCase = fetchNearMissUseCase,
       _fetchNearMissDetailsUseCase = fetchNearMissDetailsUseCase,
       _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
       _getAccidentsByOrganizationUseCase = getAccidentsByOrganizationUseCase,
       _getAccidentsDetailsUseCase = getAccidentsDetailsUseCase,
       super(HealthSafetyInitial()) {
    on<FetchNearMissEvent>(_fetchNearMiss);
    on<FetchNearMissDetailsEvent>(_fetchNearMissDetails);
    on<FetchAuditComplianceEvent>(_fetchAuditComplianceSummary);
    on<FetchAuditComplianceDetailsEvent>(_fetchAuditComplianceDetails);
    on<FetchAuditFindingsEvent>(_fetchAuditFindings);
    on<UpdateNearMissDetailSliderIndex>(_updateNearMissDetailSliderIndex);
    on<GetAccidentsByOrganizationEvent>(_onGetAccidentsByOrganizationEvent);
    on<GetAccidentsDetailsEvent>(_onGetAccidentsDetailsEvent);
  }

  final FetchAuditComplianceUseCase _fetchAuditComplianceUseCase;
  final FetchAuditComplianceDetailsUseCase _fetchAuditComplianceDetailsUseCase;
  final FetchAuditFindingsUseCase _fetchAuditFindingsUseCase;
  final FetchNearMissUseCase _fetchNearMissUseCase;
  final FetchNearMissDetailsUseCase _fetchNearMissDetailsUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;
  final GetAccidentsByOrganizationUseCase _getAccidentsByOrganizationUseCase;
  final GetAccidentsDetailsUseCase _getAccidentsDetailsUseCase;
  final List<String> organizationIds;

  Future<void> _fetchNearMiss(
    FetchNearMissEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(FetchNearMissLoading());

    final k1ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.AUDIT.K1.THRESHOLDS',
    );
    final k6ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.AUDIT.K6.THRESHOLDS',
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

    final k1Thresholds = k1Threshold.getOrElse(() => []);
    final k6Thresholds = k6Threshold.getOrElse(() => []);

    final nearMisses = <NearMissEntity>[];
    final failures = <Failure>[];
    k1Result.fold(failures.add, nearMisses.add);
    k6Result.fold(failures.add, nearMisses.add);

    if (nearMisses.length < 2) {
      emit(const FetchNearMissError(Failure(message: 'An error occurred')));
      return;
    }

    if (k1Thresholds.isEmpty || k6Thresholds.isEmpty) {
      failures.add(const NotFoundFailure(message: 'Data Not Found'));
    }

    log('failures: $failures');
    if (failures.isNotEmpty) {
      final notFoundFailure = failures.firstWhere((f) => f is NotFoundFailure);

      emit(FetchNearMissError(notFoundFailure));

      return;
    }

    emit(
      FetchNearMissLoaded(
        k1NearMiss: nearMisses.first,
        k1Thresholds: k1Thresholds,
        k6NearMiss: nearMisses.last,
        k6Thresholds: k6Thresholds,
      ),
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
      (failure) {
        log('failure nearmiss: ${failure.message}');
        emit(FetchNearMissDetailsError(failure: failure));
      },
      (nearMissDetails) {
        if (nearMissDetails.isEmpty) {
          emit(
            const FetchNearMissDetailsError(
              failure: NotFoundFailure(message: 'Data Not Found'),
            ),
          );
          return;
        }

        emit(FetchNearMissDetailsLoaded(nearMissDetails: nearMissDetails));
      },
    );
  }

  FutureOr<void> _fetchAuditComplianceSummary(
    FetchAuditComplianceEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(FetchAuditComplianceLoading());

    final k1ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.AUDIT.K1.THRESHOLDS',
    );
    final k6ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.AUDIT.K6.THRESHOLDS',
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
      _fetchAuditComplianceUseCase(k6Params),
    ).wait;

    final k1Thresholds = k1ThresholdsResult.getOrElse(() => []);
    final k6Thresholds = k6ThresholdsResult.getOrElse(() => []);

    final auditCompliances = <AuditComplianceSummaryEntity>[];
    final failures = <Failure>[];
    k1Result.fold(failures.add, auditCompliances.add);
    k6Result.fold(failures.add, auditCompliances.add);

    final isNotFound =
        (failures.every((e) => e is NotFoundFailure) && failures.isNotEmpty) ||
        (k1Thresholds.isEmpty && k6Thresholds.isEmpty);

    if (isNotFound) {
      return emit(
        const FetchAuditComplianceError(
          NotFoundFailure(message: 'Data Not Found'),
        ),
      );
    }

    if (auditCompliances.length < 2) {
      return emit(
        const FetchAuditComplianceError(Failure(message: 'An error occurred')),
      );
    }

    emit(
      FetchAuditComplianceLoaded(
        (auditCompliances.first, k1Thresholds),
        (auditCompliances.last, k6Thresholds),
      ),
    );
  }

  FutureOr<void> _fetchAuditComplianceDetails(
    FetchAuditComplianceDetailsEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(FetchAuditComplianceDetailsLoading());

    final thresholdsParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'hse',
      boxKey:
          'L2.AUDIT.COMPLIANCE.${event.organizationId}.${event.category}.THRESHOLDS',
    );

    final params = FetchAuditComplianceDetailsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: event.category,
      indexName: event.indexName,
    );

    final (thresholdResult, result) = await (
      _getThresholdByCategoryUseCase(thresholdsParams),
      _fetchAuditComplianceDetailsUseCase(params),
    ).wait;

    thresholdResult.fold(
      (thresholdFailure) =>
          emit(FetchAuditComplianceDetailsError(thresholdFailure)),
      (thresholdList) {
        bool _condition(ThresholdEntity e) => false;

        final threshold = thresholdList.firstWhere(
          _condition,
          orElse: ThresholdEntity.empty,
        );

        // if (threshold == ThresholdEntity.empty()) {
        //   return emit(const FetchAuditComplianceDetailsError(
        //       NotFoundFailure(message: 'Data Not Found')));
        // }

        result.fold(
          (failure) => emit(FetchAuditComplianceDetailsError(failure)),
          (auditComplianceDetail) => emit(
            FetchAuditComplianceDetailsLoaded(auditComplianceDetail, threshold),
          ),
        );
      },
    );
  }

  FutureOr<void> _fetchAuditFindings(
    FetchAuditFindingsEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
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

  Future<void> _onGetAccidentsByOrganizationEvent(
    GetAccidentsByOrganizationEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(GetAccidentsByOrganizationLoading());
    final datas =
        <
          (
            GetThresholdByCategoryUseCaseParams,
            GetAccidentsByOrganizationUseCaseParams,
          )
        >[];

    for (final organizationId in organizationIds) {
      final thresholdParams = GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'hse',
        boxKey: 'L1.ACCIDENTS.${organizationId}.THRESHOLDS',
      );
      final accidentsParams = GetAccidentsByOrganizationUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      datas.add((thresholdParams, accidentsParams));
    }

    final results = await Future.wait([
      for (final data in datas)
        (
          _getThresholdByCategoryUseCase(data.$1),
          _getAccidentsByOrganizationUseCase(data.$2),
        ).wait,
    ]);

    final combinedDatas = <(AccidentsSummaryEntity, ThresholdEntity)>[];
    final failures = <Failure>[];
    bool _condition(ThresholdEntity e) =>
        e.thresholdName.toLowerCase() == 'accidents';

    for (var i = 0; i < organizationIds.length; i++) {
      final (thresholdResult, accidentResult) = results[i];

      final thresholds = thresholdResult.getOrElse(() => []);

      final threshold = thresholds.firstWhere(
        _condition,
        orElse: ThresholdEntity.empty,
      );

      if (threshold == ThresholdEntity.empty()) {
        failures.add(const NotFoundFailure(message: 'Data Not Found'));
        continue;
      }

      accidentResult.fold(
        failures.add,
        (accident) => combinedDatas.add((accident, threshold)),
      );
    }

    if (failures.isNotEmpty) {
      final failureToEmit = failures.firstWhere(
        (f) => f is! NotFoundFailure,
        orElse: () => failures.first,
      );

      return emit(GetAccidentsByOrganizationFailure(failure: failureToEmit));
    }

    emit(GetAccidentsByOrganizationSuccess(combinedDatas: combinedDatas));
  }

  FutureOr<void> _onGetAccidentsDetailsEvent(
    GetAccidentsDetailsEvent event,
    Emitter<HealthSafetyState> emit,
  ) async {
    emit(GetAccidentsDetailsLoading());

    final thresholdsParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'hse',
      boxKey:
          'L2.ACCIDENTS.${event.organizationId}.${event.location}.THRESHOLDS',
    );

    final accidentsDetailsParams = GetAccidentsDetailsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      location: event.location,
    );

    final (thresholdsResult, accidentsDetailsResult) = await (
      _getThresholdByCategoryUseCase(thresholdsParams),
      _getAccidentsDetailsUseCase(accidentsDetailsParams),
    ).wait;

    thresholdsResult.fold(
      (thresholdFailure) =>
          emit(GetAccidentsDetailsFailure(failure: thresholdFailure)),
      (thresholdList) {
        bool _condition(ThresholdEntity e) =>
            e.thresholdName.toLowerCase() == 'accidents';

        final threshold = thresholdList.firstWhere(
          _condition,
          orElse: ThresholdEntity.empty,
        );

        if (threshold == ThresholdEntity.empty()) {
          return emit(
            GetAccidentsDetailsFailure(
              failure: const NotFoundFailure(message: 'Data Not Found'),
            ),
          );
        }

        accidentsDetailsResult.fold(
          (accidentDetailsFailure) =>
              emit(GetAccidentsDetailsFailure(failure: accidentDetailsFailure)),
          (accidentsDetails) => emit(
            GetAccidentsDetailsSuccess(
              accidentsDetails: accidentsDetails,
              threshold: threshold,
            ),
          ),
        );
      },
    );
  }
}
