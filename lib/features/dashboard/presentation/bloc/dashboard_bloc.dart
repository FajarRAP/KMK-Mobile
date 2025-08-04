import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/auth/domain/entities/access_credentials_entity.dart';
import 'package:kmk/features/auth/domain/usecases/get_access_credentials_from_local_usecase.dart';
import 'package:kmk/features/dashboard/domain/entities/summary_dashboard_entity.dart';

import '../../../../core/params/params.dart';
import '../../../auth/domain/usecases/get_access_token_usecase.dart';
import '../../domain/usecases/get_summary_dashboard_usecase.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetSummaryDashboardUseCase getSummaryDashboardUseCase;
  final GetAccessTokenUseCase getAccessTokenUsecase;
  final GetAccessCredentialsFromLocalUseCase
  getAccessCredentialsFromLocalUseCase;

  DashboardBloc({
    required this.getSummaryDashboardUseCase,
    required this.getAccessTokenUsecase,
    required this.getAccessCredentialsFromLocalUseCase,
  }) : super(DashboardInitial()) {
    on<DashboardGetDefaultSummaryDashboard>(_onGetDefaultSummaryDashboard);
  }

  Future<void> _onGetDefaultSummaryDashboard(
    DashboardGetDefaultSummaryDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardGetSummaryDashboardLoading());

    final accessToken = getAccessTokenUsecase.call();
    final summaryDashboard = await getSummaryDashboardUseCase.call(
      event.params,
      accessToken,
    );
    final accessCredentials = getAccessCredentialsFromLocalUseCase.call();

    summaryDashboard.fold(
      (failure) {
        log('failure: ${failure.message}');
        emit(
          DashboardGetSummaryDashboardFailure(errorMessage: failure.message),
        );
      },
      (summaryDashboardEntity) {
        log('summaryDashboardEntity: $summaryDashboardEntity');

        accessCredentials.fold(
          (failure) {
            DashboardGetSummaryDashboardFailure(errorMessage: failure.message);
          },
          (accessCredentialsEntity) {
            emit(
              DashboardGetSummaryDashboardSuccess(
                summaryDashboardEntity: summaryDashboardEntity,
                accessCredentialsEntity: accessCredentialsEntity,
              ),
            );
          },
        );
      },
    );
  }
}
