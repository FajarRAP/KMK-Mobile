import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/enums/enums.dart';

import '../../../auth/domain/entities/access_credentials_entity.dart';
import '../../../auth/domain/usecases/get_access_credentials_from_local_usecase.dart';
import '../../../auth/domain/usecases/get_access_token_usecase.dart';
import '../../../auth/domain/usecases/get_user_org_id.dart';
import '../../domain/entities/calculated_dashboard_entity.dart';
import '../../domain/usecases/get_calculated_dashboard.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetAccessTokenUseCase getAccessTokenUseCase;
  final GetUserOrgId getUserOrgId;
  final GetCalculatedDashboard getCalculatedDashboard;
  final GetAccessCredentialsFromLocalUseCase
  getAccessCredentialsFromLocalUseCase;

  DashboardBloc({
    required this.getAccessTokenUseCase,
    required this.getUserOrgId,
    required this.getCalculatedDashboard,
    required this.getAccessCredentialsFromLocalUseCase,
  }) : super(DashboardInitial()) {
    on<DashboardGetDefaultSummaryDashboard>(_onGetDefaultSummaryDashboard);
  }

  Future<void> _onGetDefaultSummaryDashboard(
    DashboardGetDefaultSummaryDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardGetSummaryDashboardLoading());

    final accessToken = getAccessTokenUseCase.call();

    final orgId = getUserOrgId.call();

    final dashboard = await getCalculatedDashboard.call(
      accessToken!,
      event.startDate,
      event.endDate,
      orgId!,
      event.periodCategory,
    );

    final accessCredentials = getAccessCredentialsFromLocalUseCase.call();

    dashboard.fold(
      (failure) {
        emit(
          DashboardGetSummaryDashboardFailure(
            errorType: failure.type ?? ErrorType.unexpected,
            errorMessage: failure.message,
          ),
        );
      },
      (calculatedDashboard) {
        accessCredentials.fold(
          (failure) => emit(
            DashboardGetAccessCredentialsFailure(errorMessage: failure.message),
          ),
          (accessCredentials) {
            emit(
              DashboardGetSummaryDashboardSuccess(
                calculatedDashboard: calculatedDashboard,
                accessCredentials: accessCredentials,
              ),
            );
          },
        );
      },
    );
  }
}
