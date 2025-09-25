import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/enums/enums.dart';

import '../../../../core/params/params.dart';
import '../../../auth/domain/entities/user_access_entity.dart';
import '../../../auth/domain/usecases/get_access_token_use_case.dart';
import '../../domain/entities/calculated_dashboard_entity.dart';
import '../../domain/usecases/get_calculated_dashboard.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetAccessTokenUseCase getAccessTokenUseCase;
  final GetCalculatedDashboard getCalculatedDashboard;

  DashboardBloc({
    required this.getAccessTokenUseCase,
    required this.getCalculatedDashboard,
  }) : super(DashboardInitial()) {
    on<DashboardGetDefaultSummaryDashboard>(_onGetDefaultSummaryDashboard);
  }

  Future<void> _onGetDefaultSummaryDashboard(
    DashboardGetDefaultSummaryDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardGetSummaryDashboardLoading());

    final accessToken = getAccessTokenUseCase.call(NoParams());

    // final orgId = getUserOrgId.call();

    final dashboard = await getCalculatedDashboard.call(
      'accessToken!',
      event.startDate,
      event.endDate,
      event.organizationId,
      event.periodCategory,
    );

    // final accessCredentials = getAccessCredentialsFromLocalUseCase.call();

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
}
