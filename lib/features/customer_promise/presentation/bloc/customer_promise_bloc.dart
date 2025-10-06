import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/entities/sustainability_detail_entity.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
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
  })  : _fetchFirstTimeThroughUseCase = fetchFirstTimeThroughUseCase,
        _fetchFirstTimeThroughCategoriesUseCase =
            fetchFirstTimeThroughCategoriesUseCase,
        _fetchSustainabilityUseCase = fetchSustainabilityUseCase,
        _fetchSustainabilityDetailUseCase = fetchSustainabilityDetailUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        super(CustomerPromiseInitial()) {
    on<FetchFirstTimeThroughEvent>(_fetchFirstTimeThrough);
    on<FetchFirstTimeThroughCategoryEvent>(_fetchFirstTimeThroughCategory);
    on<FetchSustainabilityEvent>(_fetchSustainability);
    on<FetchSustainabilityDetailEvent>(_fetchSustainabilityDetail);
  }

  final FetchFirstTimeThroughUseCase _fetchFirstTimeThroughUseCase;
  final FetchFirstTimeThroughCategoriesUseCase
      _fetchFirstTimeThroughCategoriesUseCase;
  final FetchSustainabilityUseCase _fetchSustainabilityUseCase;
  final FetchSustainabilityDetailUseCase _fetchSustainabilityDetailUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;

  FutureOr<void> _fetchFirstTimeThrough(
    FetchFirstTimeThroughEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchFirstTimeThroughLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'FTT',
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

    final (thresholdResult, k1Result, k6Result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _fetchFirstTimeThroughUseCase(k1params),
      _fetchFirstTimeThroughUseCase(k6params)
    ).wait;

    final thresholds = thresholdResult
        .getOrElse(() => [])
        .where((e) => !e.thresholdName.toLowerCase().contains('index rate'))
        .toList();

    final firstTimeThroughs = <FirstTimeThroughEntity>[];
    k1Result.fold((failure) => emit(FetchFirstTimeThroughError(failure)),
        (firstTimeThrough) => firstTimeThroughs.add(firstTimeThrough));
    k6Result.fold((failure) => emit(FetchFirstTimeThroughError(failure)),
        (firstTimeThrough) => firstTimeThroughs.add(firstTimeThrough));

    if (firstTimeThroughs.length == 2) {
      emit(FetchFirstTimeThroughLoaded(firstTimeThroughs, thresholds));
    }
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

    final thresholds = thresholdResult
        .getOrElse(() => [])
        .where((e) => !e.thresholdName.toLowerCase().contains('index rate'))
        .toList();

    result.fold(
      (failure) => emit(FetchFirstTimeThroughCategoryError(failure)),
      (categories) =>
          emit(FetchFirstTimeThroughCategoryLoaded(categories, thresholds)),
    );
  }

  FutureOr<void> _fetchSustainability(FetchSustainabilityEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(FetchSustainabilityLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: 'K1',
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'Sustainability',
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
    final (k1Result, k6Result, thresholdResult) = await (
      _fetchSustainabilityUseCase(k1Params),
      _fetchSustainabilityUseCase(k6Params),
      _getThresholdByCategoryUseCase(thresholdParams)
    ).wait;

    final thresholds = thresholdResult
        .getOrElse(() => [])
        .where((e) => !e.thresholdName.toLowerCase().contains('index rate'))
        .toList();

    final sustainabilities = <SustainabilityEntity>[];
    k1Result.fold((failure) => emit(FetchSustainabilityError(failure)),
        (firstTimeThrough) => sustainabilities.add(firstTimeThrough));
    k6Result.fold((failure) => emit(FetchSustainabilityError(failure)),
        (firstTimeThrough) => sustainabilities.add(firstTimeThrough));

    if (sustainabilities.length == 2) {
      emit(FetchSustainabilityLoaded(sustainabilities, thresholds));
    }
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

    final thresholds = thresholdResult
        .getOrElse(() => [])
        .where((e) => !e.thresholdName.toLowerCase().contains('index rate'))
        .toList();

    result.fold(
      (failure) => emit(FetchSustainabilityDetailError(failure)),
      (sustainabilityDetail) => emit(
          FetchSustainabilityDetailLoaded(sustainabilityDetail, thresholds)),
    );
  }
}
