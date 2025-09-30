import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/enums/enums.dart';
import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/user_access_entity.dart';
import '../../domain/entities/calculated_dashboard_entity.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/usecases/fetch_dashboard_summaries_use_case.dart';
import '../../domain/usecases/get_calculated_dashboard.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({
    required GetCalculatedDashboard getCalculatedDashboard,
    required FetchDashboardSummariesUseCase fetchDashboardSummariesUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
  })  : _getCalculatedDashboard = getCalculatedDashboard,
        _fetchDashboardSummariesUseCase = fetchDashboardSummariesUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        super(const DashboardInitial()) {
    on<DashboardGetDefaultSummaryDashboard>(_onGetDefaultSummaryDashboard);
    on<FetchDashboardSummariesEvent>(_fetchDashboardSummaries);
  }

  final GetCalculatedDashboard _getCalculatedDashboard;
  final FetchDashboardSummariesUseCase _fetchDashboardSummariesUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;

  Future<void> _onGetDefaultSummaryDashboard(
    DashboardGetDefaultSummaryDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardGetSummaryDashboardLoading());

    String? accessToken;

    // final accessTokenUseCase = await getAccessTokenUseCase(NoParams());

    // accessTokenUseCase.fold(
    //   (l) => null,
    //   (r) => accessToken = r,
    // );

    final dashboard = await _getCalculatedDashboard(
      accessToken ?? '',
      event.startDate,
      event.endDate,
      'KMK',
      'weekly',
    );

    dashboard.fold(
      (failure) {
        emit(
          DashboardGetSummaryDashboardFailure(
            type: failure.type ?? ErrorType.unexpected,
            errorMessage: failure.message,
          ),
        );
      },
      (calculatedDashboard) {
        emit(
          DashboardGetSummaryDashboardSuccess(
            calculatedDashboard: calculatedDashboard,
            accessCredentials: event.userAccess,
          ),
        );
        // accessCredentials.fold(
        //   (failure) => emit(
        //     DashboardGetAccessCredentialsFailure(errorMessage: failure.message),
        //   ),
        //   (accessCredentials) {
        //     emit(
        //       DashboardGetSummaryDashboardSuccess(
        //         calculatedDashboard: calculatedDashboard,
        //         accessCredentials: accessCredentials,
        //       ),
        //     );
        //   },
        // );
      },
    );
  }

  FutureOr<void> _fetchDashboardSummaries(
      FetchDashboardSummariesEvent event, Emitter<DashboardState> emit) async {
    emit(const FetchDashboardSummariesLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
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
}
