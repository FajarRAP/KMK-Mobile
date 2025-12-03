import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/target_entity.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/fetch_targets_use_case.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_defect_organization_entity.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/on_time_production_entity.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../domain/usecases/fetch_cost_defect_by_organization_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_details_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_qc_accuracy_use_case.dart';
import '../../domain/usecases/fetch_cost_defect_qc_detection_use_case.dart';
import '../../domain/usecases/fetch_costing_mi_score_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../../domain/usecases/fetch_on_time_production_use_case.dart';
import '../../domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../domain/usecases/fetch_sustainability_use_case.dart';

part 'customer_promise_event.dart';
part 'customer_promise_state.dart';

class CustomerPromiseBloc
    extends Bloc<CustomerPromiseEvent, CustomerPromiseState> {
  CustomerPromiseBloc({
    required FetchFirstTimeThroughUseCase fetchFirstTimeThroughUseCase,
    required FetchFirstTimeThroughCategoriesUseCase
        fetchFirstTimeThroughCategoriesUseCase,
    required FetchSustainabilityUseCase fetchSustainabilityUseCase,
    required FetchSustainabilityDetailUseCase fetchSustainabilityDetailUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
    required FetchOnTimeProductionUseCase fetchOnTimeProductionUseCase,
    required FetchCostDefectByOrganizationUseCase
        fetchCostDefectByOrganizationUseCase,
    required FetchCostDefectDetailsUseCase fetchCostDefectDetailsUseCase,
    required FetchCostDefectQcDetectionUseCase
        fetchCostDefectQcDetectionUseCase,
    required FetchCostDefectQcAccuracyUseCase fetchCostDefectQcAccuracyUseCase,
    required FetchCostingMiScoreUseCase fetchCostingMiScoreUseCase,
    required FetchTargetsUseCase fetchTargetsUseCase,
    required this.organizationIds,
  })  : _fetchFirstTimeThroughUseCase = fetchFirstTimeThroughUseCase,
        _fetchFirstTimeThroughCategoriesUseCase =
            fetchFirstTimeThroughCategoriesUseCase,
        _fetchSustainabilityUseCase = fetchSustainabilityUseCase,
        _fetchSustainabilityDetailUseCase = fetchSustainabilityDetailUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        _fetchOnTimeProductionUseCase = fetchOnTimeProductionUseCase,
        _fetchCostDefectByOrganizationUseCase =
            fetchCostDefectByOrganizationUseCase,
        _fetchCostDefectDetailsUseCase = fetchCostDefectDetailsUseCase,
        _fetchCostDefectQcDetectionUseCase = fetchCostDefectQcDetectionUseCase,
        _fetchCostDefectQcAccuracyUseCase = fetchCostDefectQcAccuracyUseCase,
        _fetchCostingMiScoreUseCase = fetchCostingMiScoreUseCase,
        _fetchTargetsUseCase = fetchTargetsUseCase,
        super(CustomerPromiseInitial()) {
    on<FetchFirstTimeThroughEvent>(_fetchFirstTimeThrough);
    on<FetchFirstTimeThroughCategoryEvent>(_fetchFirstTimeThroughCategory);
    on<FetchOnTimeProductionEvent>(_fetchOnTimeProductionEvent);
    on<FetchCostDefectByOrganizationEvent>(_fetchCostDefectByOrganizationEvent);
    on<FetchCostDefectDetailsEvent>(_fetchCostDefectDetailsEvent);
    on<FetchCostDefectQcDetectionEvent>(_fetchCostDefectQcDetectionEvent);
    on<FetchCostDefectQcAccuracyEvent>(_fetchCostDefectQcAccuracyEvent);
    on<FetchSustainabilityEvent>(_fetchSustainability);
    on<FetchSustainabilityDetailEvent>(_fetchSustainabilityDetail);
    on<FetchCostingMiScoreEvent>(_fetchCostingMiScoreEvent);
  }

  final FetchFirstTimeThroughUseCase _fetchFirstTimeThroughUseCase;
  final FetchFirstTimeThroughCategoriesUseCase
      _fetchFirstTimeThroughCategoriesUseCase;
  final FetchSustainabilityUseCase _fetchSustainabilityUseCase;
  final FetchSustainabilityDetailUseCase _fetchSustainabilityDetailUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;
  final FetchOnTimeProductionUseCase _fetchOnTimeProductionUseCase;
  final FetchCostDefectByOrganizationUseCase
      _fetchCostDefectByOrganizationUseCase;
  final FetchCostDefectDetailsUseCase _fetchCostDefectDetailsUseCase;
  final FetchCostDefectQcDetectionUseCase _fetchCostDefectQcDetectionUseCase;
  final FetchCostDefectQcAccuracyUseCase _fetchCostDefectQcAccuracyUseCase;
  final FetchCostingMiScoreUseCase _fetchCostingMiScoreUseCase;
  final FetchTargetsUseCase _fetchTargetsUseCase;
  final List<String> organizationIds;

  FutureOr<void> _fetchFirstTimeThrough(
    FetchFirstTimeThroughEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(const FetchFirstTimeThroughLoading());

    final datas = <(
      GetThresholdByCategoryUseCaseParams,
      FetchFirstTimeThroughUseCaseParams
    )>[];

    for (final organizationId in organizationIds) {
      final thresholdParams = GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'FTT',
        boxKey: 'L1.FTT.$organizationId.THRESHOLDS',
      );
      final dataParams = FetchFirstTimeThroughUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      datas.add((thresholdParams, dataParams));
    }

    final result = await Future.wait([
      for (final data in datas)
        (
          _getThresholdByCategoryUseCase(data.$1),
          _fetchFirstTimeThroughUseCase(data.$2),
        ).wait,
    ]);

    final combinedDatas = <(List<ThresholdEntity>, FirstTimeThroughEntity)>[];
    final failures = <Failure>[];

    for (var i = 0; i < organizationIds.length; i++) {
      final (thresholdsResult, dataResult) = result[i];

      thresholdsResult.fold(
        (thresholdFailure) =>
            emit(FetchFirstTimeThroughCategoryFailure(thresholdFailure)),
        (thresholdList) {
          ThresholdEntity? ftt;
          ThresholdEntity? defectRate;
          for (final e in thresholdList) {
            final name = e.thresholdName.toLowerCase();
            if (name == 'ftt') {
              ftt = e;
            } else if (name == 'defect rate') {
              defectRate = e;
            }

            if (ftt != null && defectRate != null) {
              break;
            }
          }

          final thresholds = [
            ftt ?? ThresholdEntity.empty(),
            defectRate ?? ThresholdEntity.empty(),
          ];

          if (thresholds.contains(ThresholdEntity.empty())) {
            return emit(
                const FetchFirstTimeThroughCategoryFailure(NotFoundFailure()));
          }

          dataResult.fold(
              failures.add,
              (firstTimeThroughs) =>
                  combinedDatas.add((thresholds, firstTimeThroughs)));
        },
      );
    }

    if (failures.isNotEmpty) {
      final failureToEmit = failures.firstWhere((f) => f is! NotFoundFailure,
          orElse: () => failures.first);

      return emit(FetchFirstTimeThroughFailure(failureToEmit));
    }

    emit(FetchFirstTimeThroughSuccess(datas: combinedDatas));
  }

  FutureOr<void> _fetchFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoryEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(const FetchFirstTimeThroughCategoryLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'FTT',
      boxKey:
          'L2.FTT.${event.organizationId}.${event.dataType}.${event.category}.THRESHOLDS',
    );
    final params = FetchFirstTimeThroughCategoriesUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: event.category,
      dataType: event.dataType,
    );

    final (thresholdResult, result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _fetchFirstTimeThroughCategoriesUseCase(params)
    ).wait;

    thresholdResult.fold(
      (thresholdFailure) =>
          emit(FetchFirstTimeThroughCategoryFailure(thresholdFailure)),
      (thresholdList) {
        ThresholdEntity? ftt;
        ThresholdEntity? defectRate;
        for (final e in thresholdList) {
          final name = e.thresholdName.toLowerCase();
          if (name == 'ftt') {
            ftt = e;
          } else if (name == 'defect rate') {
            defectRate = e;
          }

          if (ftt != null && defectRate != null) {
            break;
          }
        }

        final thresholds = [
          ftt ?? ThresholdEntity.empty(),
          defectRate ?? ThresholdEntity.empty(),
        ];

        if (thresholds.contains(ThresholdEntity.empty())) {
          final message =
              'data ${event.organizationId} ${event.dataType} ${event.category} not found';
          return emit(FetchFirstTimeThroughCategoryFailure(
              NotFoundFailure(message: message.toUpperCase())));
        }

        result.fold(
            (resultFailure) =>
                emit(FetchFirstTimeThroughCategoryFailure(resultFailure)),
            (firstTimeThroughs) => firstTimeThroughs.isEmpty
                ? emit(const FetchFirstTimeThroughCategoryFailure(
                    NotFoundFailure()))
                : emit(FetchFirstTimeThroughCategorySuccess(data: (
                    event.dataType.toLowerCase().contains('ftt')
                        ? thresholds.first
                        : thresholds.last,
                    firstTimeThroughs
                  ))));
      },
    );
  }

  FutureOr<void> _fetchSustainability(FetchSustainabilityEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(const FetchSustainabilityLoading());

    final datas = <(
      GetThresholdByCategoryUseCaseParams,
      FetchSustainabilityUseCaseParams
    )>[];

    for (final organizationId in organizationIds) {
      final thresholdParams = GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'Sustainability',
        boxKey: 'L1.SUSTAINABILITY.$organizationId.THRESHOLDS',
      );
      final dataParams = FetchSustainabilityUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      datas.add((thresholdParams, dataParams));
    }

    final result = await Future.wait([
      for (final data in datas)
        (
          _getThresholdByCategoryUseCase(data.$1),
          _fetchSustainabilityUseCase(data.$2),
        ).wait,
    ]);

    final combinedDatas = <(List<ThresholdEntity>, SustainabilityEntity)>[];
    final failures = <Failure>[];
    bool _condition(ThresholdEntity e) =>
        e.category.toLowerCase() == 'sustainability';

    for (var i = 0; i < organizationIds.length; i++) {
      final (thresholdsResult, dataResult) = result[i];
      final thresholds =
          thresholdsResult.getOrElse(() => []).where(_condition).toList();

      if (thresholds.contains(ThresholdEntity.empty()) || thresholds.isEmpty) {
        failures.add(const NotFoundFailure());
        continue;
      }

      dataResult.fold(
        failures.add,
        (sustainabilities) => combinedDatas.add((thresholds, sustainabilities)),
      );
    }

    if (failures.isNotEmpty) {
      final failureToEmit = failures.firstWhere((f) => f is! NotFoundFailure,
          orElse: () => failures.first);

      return emit(FetchSustainabilityFailure(failureToEmit));
    }

    emit(FetchSustainabilitySuccess(datas: combinedDatas));
  }

  FutureOr<void> _fetchSustainabilityDetail(
      FetchSustainabilityDetailEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(const FetchSustainabilityDetailLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'Sustainability',
      boxKey:
          'L2.SUSTAINABILITY.${event.organizationId}.${event.bucketName}.${event.groupName}.THRESHOLDS',
    );
    final targetsParams = FetchTargetsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final params = FetchSustainabilityDetailUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      bucketName: event.bucketName,
      groupName: event.groupName,
    );

    final (thresholdResult, targetResult, result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _fetchTargetsUseCase(targetsParams),
      _fetchSustainabilityDetailUseCase(params)
    ).wait;

    thresholdResult.fold(
      (thresholdFailure) =>
          emit(FetchSustainabilityDetailFailure(thresholdFailure)),
      (thresholdList) {
        if (thresholdList.contains(ThresholdEntity.empty())) {
          final message =
              'data ${event.organizationId} ${event.groupName} not found';
          return emit(FetchSustainabilityDetailFailure(
              NotFoundFailure(message: message.toUpperCase())));
        }

        targetResult.fold(
            (targetFailure) =>
                emit(FetchSustainabilityDetailFailure(targetFailure)),
            (targetList) {
          if (targetList.isEmpty) {
            final message =
                'data ${event.organizationId} ${event.groupName} not found';
            return emit(FetchSustainabilityDetailFailure(
                NotFoundFailure(message: message.toUpperCase())));
          }

          result.fold(
              (resultFailure) =>
                  emit(FetchSustainabilityDetailFailure(resultFailure)),
              (sustainability) => emit(FetchSustainabilityDetailSuccess(
                  data: (thresholdList, targetList, sustainability))));
        });
      },
    );
  }

  Future<void> _fetchOnTimeProductionEvent(
    FetchOnTimeProductionEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchOnTimeProductionLoading());

    final allOnTimeProductions = <String, List<OnTimeProductionEntity>>{};
    final allThresholds = <String, ThresholdEntity>{};

    for (var organizationId in organizationIds) {
      final fetchOnTimeProductionUseCaseParams =
          FetchOnTimeProductionUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );

      final getThresholdByCategoryUseCaseParams =
          GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        boxKey: 'L1.ONTIMEPRODUCTION.$organizationId.THRESHOLD',
      );

      final (onTimeProductionsEither, thresholdsResult) = await (
        _fetchOnTimeProductionUseCase(fetchOnTimeProductionUseCaseParams),
        _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
      ).wait;

      thresholdsResult.fold(
        (l) {
          emit(FetchOnTimeProductionFailure(failure: l));
          return;
        },
        (r) {
          if (r.isNotEmpty) {
            allThresholds[organizationId] = r.singleWhere(
              (threshold) => threshold.thresholdName == 'FOTP',
            );
          }
        },
      );

      onTimeProductionsEither.fold(
        (l) {
          emit(FetchOnTimeProductionFailure(failure: l));
          return;
        },
        (r) {
          allOnTimeProductions[organizationId] = r;
        },
      );
    }

    log('result _fetchOnTimeProductionEvent: $allOnTimeProductions, $allThresholds');

    if (allOnTimeProductions.isNotEmpty && allThresholds.isNotEmpty) {
      emit(FetchOnTimeProductionSuccess(
        allOnTimeProductions: allOnTimeProductions,
        allThresholds: allThresholds,
      ));
    } else {
      emit(FetchOnTimeProductionFailure(
        failure: const NotFoundFailure(
          message: 'Data Not Found',
        ),
      ));
    }
  }

  FutureOr<void> _fetchCostDefectByOrganizationEvent(
    FetchCostDefectByOrganizationEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostDefectByOrganizationLoading());

    bool _condition(ThresholdEntity e) =>
        e.thresholdName.toLowerCase() == 'concp' ||
        e.thresholdName.toLowerCase() == 'qc detection' ||
        e.thresholdName.toLowerCase() == 'qc accuracy';

    final k1ThresholdsParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.COST_DEFECT.K1.THRESHOLDS',
    );
    final k6ThresholdsParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.COST_DEFECT.K6.THRESHOLDS',
    );

    final k1Params = FetchCostDefectByOrganizationUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6Params = FetchCostDefectByOrganizationUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final (k1ThresholdsResult, k6ThresholdsResult, k1Result, k6Result) = await (
      _getThresholdByCategoryUseCase(k1ThresholdsParams),
      _getThresholdByCategoryUseCase(k6ThresholdsParams),
      _fetchCostDefectByOrganizationUseCase(k1Params),
      _fetchCostDefectByOrganizationUseCase(k6Params),
    ).wait;

    final k1Thresholds = k1ThresholdsResult.getOrElse(() => []);
    final k6Thresholds = k6ThresholdsResult.getOrElse(() => []);

    final costDefects = <List<CostDefectOrganizationEntity>>[];
    final failures = <Failure>[];
    k1Result.fold(failures.add, costDefects.add);
    k6Result.fold(failures.add, costDefects.add);

    final isNotFound =
        (failures.every((e) => e is NotFoundFailure) && failures.isNotEmpty) ||
            (k1Thresholds.isEmpty && k6Thresholds.isEmpty);

    if (isNotFound) {
      return emit(const FetchCostDefectByOrganizationFailure(
          failure: NotFoundFailure(message: 'Data Not Found')));
    }

    if (costDefects.length < 2) {
      return emit(const FetchCostDefectByOrganizationFailure(
          failure: Failure(message: 'An error occurred')));
    }

    emit(FetchCostDefectByOrganizationSuccess(
      k1Datas: (costDefects.first, k1Thresholds.where(_condition).toList()),
      k6Datas: (costDefects.last, k6Thresholds.where(_condition).toList()),
    ));
  }

  FutureOr<void> _fetchCostDefectDetailsEvent(
    FetchCostDefectDetailsEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostDefectDetailsLoading());

    final fetchCostDefectDetailsUseCaseParams =
        FetchCostDefectDetailsUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final getThresholdByCategoryUseCaseParams =
        GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L2.COST_DEFECT.${event.organizationId}.CONCP.THRESHOLDS',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostDefectDetailsUseCase(fetchCostDefectDetailsUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    final thresholds = thresholdsResult.getOrElse(() => []);

    if (thresholds.isEmpty) {
      return emit(const FetchCostDefectDetailsFailure(
        failure: NotFoundFailure(message: 'Data Not Found'),
      ));
    }

    costDefectsEither.fold(
      (l) => emit(FetchCostDefectDetailsFailure(failure: l)),
      (r) => emit(FetchCostDefectDetailsSuccess(
        costDefects: r,
        threshold: thresholds
            .singleWhere((e) => e.thresholdName.toLowerCase() == 'concp'),
        thresholds: thresholds,
      )),
    );
  }

  FutureOr<void> _fetchCostDefectQcDetectionEvent(
    FetchCostDefectQcDetectionEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostDefectDetailsLoading());

    final fetchCostDefectQcDetectionUseCaseParams =
        FetchCostDefectQcDetectionUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final getThresholdByCategoryUseCaseParams =
        GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L2.COST_DEFECT.${event.organizationId}.HFPA.THRESHOLDS',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostDefectQcDetectionUseCase(
          fetchCostDefectQcDetectionUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    final thresholds = thresholdsResult.getOrElse(() => []);

    if (thresholds.isEmpty) {
      return emit(const FetchCostDefectDetailsFailure(
        failure: NotFoundFailure(message: 'Data Not Found'),
      ));
    }

    costDefectsEither.fold(
      (l) => emit(FetchCostDefectDetailsFailure(failure: l)),
      (r) => emit(FetchCostDefectDetailsSuccess(
        costDefects: r,
        threshold: thresholds.singleWhere(
            (e) => e.thresholdName.toLowerCase() == 'qc detection'),
        thresholds: thresholds,
      )),
    );
  }

  FutureOr<void> _fetchCostDefectQcAccuracyEvent(
    FetchCostDefectQcAccuracyEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostDefectDetailsLoading());

    final fetchCostDefectQcAccuracyUseCaseParams =
        FetchCostDefectQcAccuracyUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final getThresholdByCategoryUseCaseParams =
        GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L2.COST_DEFECT.${event.organizationId}.QC.THRESHOLDS',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostDefectQcAccuracyUseCase(fetchCostDefectQcAccuracyUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    final thresholds = thresholdsResult.getOrElse(() => []);

    if (thresholds.isEmpty) {
      return emit(const FetchCostDefectDetailsFailure(
        failure: NotFoundFailure(message: 'Data Not Found'),
      ));
    }

    costDefectsEither.fold(
      (l) => emit(FetchCostDefectDetailsFailure(failure: l)),
      (r) => emit(FetchCostDefectDetailsSuccess(
        costDefects: r,
        threshold: thresholds
            .singleWhere((e) => e.thresholdName.toLowerCase() == 'qc accuracy'),
        thresholds: thresholdsResult.getOrElse(() => []),
      )),
    );
  }

  FutureOr<void> _fetchCostingMiScoreEvent(
    FetchCostingMiScoreEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostingMiScoreLoading());

    final params = FetchCostingMiScoreUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final threholdsParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'mi score',
      boxKey: 'L1.COSTING_MI_SCORE.${event.organizationId}.THRESHOLDS',
    );

    final (thresholdsResults, result) = await (
      _getThresholdByCategoryUseCase(threholdsParams),
      _fetchCostingMiScoreUseCase(params),
    ).wait;

    final thresholds = thresholdsResults.getOrElse(() => []);

    final costingMiScores = <CostingMiScoreEntity>[];
    final failures = <Failure>[];

    result.fold(failures.add, costingMiScores.addAll);

    final isNotFound =
        (failures.every((e) => e is NotFoundFailure) && failures.isNotEmpty) ||
            thresholds.isEmpty;

    if (isNotFound) {
      return emit(const FetchCostingMiScoreFailure(
          failure: NotFoundFailure(message: 'Data Not Found')));
    }

    emit(FetchCostingMiScoreSuccess(
      costingMiScores: costingMiScores,
      thresholds: thresholds,
      threshold: thresholds.first,
    ));
  }
}
