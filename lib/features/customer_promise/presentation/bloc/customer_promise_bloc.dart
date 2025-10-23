import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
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

  final organizationIds = ['K1', 'K6'];

  FutureOr<void> _fetchFirstTimeThrough(
    FetchFirstTimeThroughEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchFirstTimeThroughLoading());

    final k1ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'FTT',
      boxKey: 'L1.FTT.K1.THRESHOLDS',
    );
    final k6ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'FTT',
      boxKey: 'L1.FTT.K6.THRESHOLDS',
    );
    final k1params = FetchFirstTimeThroughUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6params = FetchFirstTimeThroughUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final (k1ThresholdsResult, k6ThresholdsResult, k1Result, k6Result) = await (
      _getThresholdByCategoryUseCase(k1ThresholdParams),
      _getThresholdByCategoryUseCase(k6ThresholdParams),
      _fetchFirstTimeThroughUseCase(k1params),
      _fetchFirstTimeThroughUseCase(k6params)
    ).wait;

    final k1Thresholds = k1ThresholdsResult.getOrElse(() => []);
    final k6Thresholds = k6ThresholdsResult.getOrElse(() => []);

    final firstTimeThroughs = <FirstTimeThroughEntity>[];
    final failures = <Failure>[];
    k1Result.fold(failures.add,
        (firstTimeThrough) => firstTimeThroughs.add(firstTimeThrough));
    k6Result.fold(failures.add,
        (firstTimeThrough) => firstTimeThroughs.add(firstTimeThrough));

    final isNotFound =
        (failures.every((e) => e is NotFoundFailure) && failures.isNotEmpty) ||
            (k1Thresholds.isEmpty && k6Thresholds.isEmpty);

    if (isNotFound) {
      return emit(const FetchFirstTimeThroughError(
          NotFoundFailure(message: 'Data Not Found')));
    }

    if (firstTimeThroughs.length < 2) {
      return emit(const FetchFirstTimeThroughError(
          Failure(message: 'An error occurred')));
    }

    emit(FetchFirstTimeThroughLoaded(
      (firstTimeThroughs.first, k1Thresholds),
      (firstTimeThroughs.last, k6Thresholds),
    ));
  }

  FutureOr<void> _fetchFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoryEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(FetchFirstTimeThroughCategoryLoading());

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

    final thresholds = thresholdResult.getOrElse(() => []);

    if (thresholds.isEmpty) {
      final message =
          'data ${event.organizationId} ${event.dataType} ${event.category} not found';
      return emit(FetchFirstTimeThroughCategoryError(
          NotFoundFailure(message: message.toUpperCase())));
    }

    result.fold(
      (failure) => emit(FetchFirstTimeThroughCategoryError(failure)),
      (categories) =>
          emit(FetchFirstTimeThroughCategoryLoaded(categories, thresholds)),
    );
  }

  FutureOr<void> _fetchSustainability(FetchSustainabilityEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(FetchSustainabilityLoading());

    final k1ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'Sustainability',
      boxKey: 'L1.SUSTAINABILITY.K1.THRESHOLDS',
    );
    final k6ThresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'Sustainability',
      boxKey: 'L1.SUSTAINABILITY.K6.THRESHOLDS',
    );
    final k1Params = FetchSustainabilityUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final k6Params = FetchSustainabilityUseCaseParams(
      organizationId: 'K6',
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final (k1ThresholdsResult, k6ThresholdsResult, k1Result, k6Result) = await (
      _getThresholdByCategoryUseCase(k1ThresholdParams),
      _getThresholdByCategoryUseCase(k6ThresholdParams),
      _fetchSustainabilityUseCase(k1Params),
      _fetchSustainabilityUseCase(k6Params),
    ).wait;

    final k1Thresholds = k1ThresholdsResult.getOrElse(() => []);
    final k6Thresholds = k6ThresholdsResult.getOrElse(() => []);

    final sustainabilities = <SustainabilityEntity>[];
    final failures = <Failure>[];
    k1Result.fold(failures.add,
        (firstTimeThrough) => sustainabilities.add(firstTimeThrough));
    k6Result.fold(failures.add,
        (firstTimeThrough) => sustainabilities.add(firstTimeThrough));

    final isNotFound =
        (failures.every((e) => e is NotFoundFailure) && failures.isNotEmpty) ||
            (k1Thresholds.isEmpty && k6Thresholds.isEmpty);

    if (isNotFound) {
      return emit(const FetchSustainabilityError(
          NotFoundFailure(message: 'Data Not Found')));
    }

    if (sustainabilities.length < 2) {
      return emit(const FetchSustainabilityError(
          Failure(message: 'An error occurred')));
    }

    emit(FetchSustainabilityLoaded(
      (sustainabilities.first, k1Thresholds),
      (sustainabilities.last, k6Thresholds),
    ));
  }

  FutureOr<void> _fetchSustainabilityDetail(
      FetchSustainabilityDetailEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(FetchSustainabilityDetailLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'Sustainability',
      boxKey:
          'L2.SUSTAINABILITY.${event.organizationId}.${event.bucketName}.${event.groupName}.THRESHOLDS',
    );
    final params = FetchSustainabilityDetailUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      bucketName: event.bucketName,
      groupName: event.groupName,
    );

    final (thresholdResult, result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _fetchSustainabilityDetailUseCase(params)
    ).wait;

    final thresholds = thresholdResult.getOrElse(() => []);

    if (thresholds.isEmpty) {
      final message =
          'data ${event.organizationId} ${event.groupName} not found';
      return emit(FetchSustainabilityDetailError(
          NotFoundFailure(message: message.toUpperCase())));
    }

    result.fold(
      (failure) => emit(FetchSustainabilityDetailError(failure)),
      (sustainabilityDetail) => emit(
          FetchSustainabilityDetailLoaded(sustainabilityDetail, thresholds)),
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
          allThresholds[organizationId] =
              r.singleWhere((e) => e.thresholdName == 'FOTP');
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
          message: 'On Time Production Data Not Found',
        ),
      ));
    }
  }

  FutureOr<void> _fetchCostDefectByOrganizationEvent(
    FetchCostDefectByOrganizationEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostDefectByOrganizationLoading());

    final allCostDefects = <String, List<CostDefectOrganizationEntity>>{};
    final allThresholds = <String, List<ThresholdEntity>>{};

    for (var organizationId in organizationIds) {
      final fetchCostDefectByOrganizationUseCaseParams =
          FetchCostDefectByOrganizationUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );

      final getThresholdByCategoryUseCaseParams =
          GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        boxKey: 'L1.COSTDEFECT.${organizationId}.THRESHOLD',
      );

      final (costDefectsEither, thresholdsResult) = await (
        _fetchCostDefectByOrganizationUseCase(
            fetchCostDefectByOrganizationUseCaseParams),
        _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
      ).wait;

      thresholdsResult.fold(
        (l) {
          emit(FetchCostDefectByOrganizationFailure(failure: l));
          return;
        },
        (r) {
          allThresholds[organizationId] = r
              .where((e) =>
                  e.thresholdName == 'CoNCP' ||
                  e.thresholdName == 'QC Detection' ||
                  e.thresholdName == 'QC Accuracy')
              .toList();
        },
      );

      costDefectsEither.fold(
        (l) {
          emit(FetchCostDefectByOrganizationFailure(failure: l));
          return;
        },
        (r) {
          allCostDefects[organizationId] = r;
        },
      );
    }

    log('result _fetchCostDefectByOrganizationEvent: $allCostDefects, $allThresholds');

    if (allCostDefects.isNotEmpty && allThresholds.isNotEmpty) {
      emit(FetchCostDefectByOrganizationSuccess(
        allCostDefects: allCostDefects,
        allThresholds: allThresholds,
      ));
    }

    // else {
    //   emit(FetchCostDefectByOrganizationFailure(
    //     failure: const NotFoundFailure(
    //       message: 'Cost Defect Data Not Found',
    //     ),
    //   ));
    // }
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
      boxKey: 'L2.COSTDEFECT.DETAILS.${event.organizationId}.THRESHOLD',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostDefectDetailsUseCase(fetchCostDefectDetailsUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    ThresholdEntity? threshold;

    thresholdsResult.fold(
      (l) {
        emit(FetchCostDefectDetailsFailure(failure: l));
        return;
      },
      (r) {
        threshold = r.singleWhere((e) => e.thresholdName == 'CoNCP');
      },
    );

    costDefectsEither.fold(
      (l) {
        emit(FetchCostDefectDetailsFailure(failure: l));
        return;
      },
      (r) {
        emit(FetchCostDefectDetailsSuccess(
          costDefects: r,
          threshold: threshold!,
        ));
      },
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
      boxKey: 'L2.COSTDEFECT.QCDETECTION.${event.organizationId}.THRESHOLD',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostDefectQcDetectionUseCase(
          fetchCostDefectQcDetectionUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    ThresholdEntity? threshold;

    thresholdsResult.fold(
      (l) {
        emit(FetchCostDefectDetailsFailure(failure: l));
        return;
      },
      (r) {
        threshold = r.singleWhere((e) => e.thresholdName == 'QC Detection');
      },
    );

    costDefectsEither.fold(
      (l) {
        emit(FetchCostDefectDetailsFailure(failure: l));
        return;
      },
      (r) {
        emit(FetchCostDefectDetailsSuccess(
          costDefects: r,
          threshold: threshold!,
        ));
      },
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
      boxKey: 'L2.COSTDEFECT.QCACCURACY.${event.organizationId}.THRESHOLD',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostDefectQcAccuracyUseCase(fetchCostDefectQcAccuracyUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    ThresholdEntity? threshold;

    thresholdsResult.fold(
      (l) {
        emit(FetchCostDefectDetailsFailure(failure: l));
        return;
      },
      (r) {
        threshold = r.singleWhere((e) => e.thresholdName == 'QC Accuracy');
      },
    );

    costDefectsEither.fold(
      (l) {
        emit(FetchCostDefectDetailsFailure(failure: l));
        return;
      },
      (r) {
        emit(FetchCostDefectDetailsSuccess(
          costDefects: r,
          threshold: threshold!,
        ));
      },
    );
  }

  FutureOr<void> _fetchCostingMiScoreEvent(
    FetchCostingMiScoreEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchCostingMiScoreLoading());

    final fetchCostingMiScoreUseCaseParams = FetchCostingMiScoreUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final getThresholdByCategoryUseCaseParams =
        GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'L1.COSTINGMISCORE.${event.organizationId}.THRESHOLD',
    );

    final (costDefectsEither, thresholdsResult) = await (
      _fetchCostingMiScoreUseCase(fetchCostingMiScoreUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    ThresholdEntity? threshold;

    thresholdsResult.fold(
      (l) {
        emit(FetchCostingMiScoreFailure(failure: l));
        return;
      },
      (r) {
        threshold = r.singleWhere((e) => e.thresholdName == 'MI Score');
      },
    );

    costDefectsEither.fold(
      (l) {
        emit(FetchCostingMiScoreFailure(failure: l));
        return;
      },
      (r) {
        emit(FetchCostingMiScoreSuccess(
          costingMiScores: r,
          threshold: threshold!,
        ));
      },
    );
  }
}
