import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/usecases/fetch_dashboard_summaries_map_use_case.dart';
import '../../domain/usecases/fetch_dashboard_summaries_use_case.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({
    required FetchDashboardSummariesUseCase fetchDashboardSummariesUseCase,
    required FetchDashboardSummariesMapUseCase
        fetchDashboardSummariesMapUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
  })  : _fetchDashboardSummariesUseCase = fetchDashboardSummariesUseCase,
        _fetchDashboardSummariesMapUseCase = fetchDashboardSummariesMapUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        super(const DashboardInitial()) {
    on<FetchDashboardSummariesEvent>(_fetchDashboardSummaries);
    on<FetchDashboardSummariesMapEvent>(_fetchDashboardSummariesMap);
  }

  final FetchDashboardSummariesUseCase _fetchDashboardSummariesUseCase;
  final FetchDashboardSummariesMapUseCase _fetchDashboardSummariesMapUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;

  FutureOr<void> _fetchDashboardSummaries(
      FetchDashboardSummariesEvent event, Emitter<DashboardState> emit) async {
    emit(const FetchDashboardSummariesLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'DASHBOARD.THRESHOLDS',
    );
    final params = FetchDashboardSummariesUseCaseParams(
      startDate: event.startDate,
      endDate: event.endDate,
      periodCategory: event.periodCategory,
    );

    final thresholdResult =
        await _getThresholdByCategoryUseCase(thresholdParams);
    final result = await _fetchDashboardSummariesUseCase(params);
    final thresholds = thresholdResult
        .getOrElse(() => [])
        .where((e) => !e.thresholdName.toLowerCase().contains('index rate'))
        .toList();
    log('$thresholds');

    result.fold(
      (failure) => emit(FetchDashboardSummariesError(failure: failure)),
      (summaries) => emit(FetchDashboardSummariesLoaded(
          summaries: summaries, thresholds: thresholds)),
    );
  }

  FutureOr<void> _fetchDashboardSummariesMap(
      FetchDashboardSummariesMapEvent event,
      Emitter<DashboardState> emit) async {
    emit(const FetchDashboardSummariesLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      boxKey: 'DASHBOARD.THRESHOLDS',
    );
    final params = FetchDashboardSummariesUseCaseParams(
      startDate: event.startDate,
      endDate: event.endDate,
      periodCategory: event.periodCategory,
    );

    final thresholdResult =
        await _getThresholdByCategoryUseCase(thresholdParams);
    final result = await _fetchDashboardSummariesMapUseCase(params);
    final thresholds = thresholdResult
        .getOrElse(() => [])
        .where((e) => !e.thresholdName.toLowerCase().contains('index rate'))
        .toList();
    log('$thresholds');

    result.fold(
      (failure) => emit(FetchDashboardSummariesError(failure: failure)),
      (summaries) => emit(FetchDashboardSummariesMapLoaded(
          summaries: summaries, thresholds: thresholds)),
    );
  }
}
