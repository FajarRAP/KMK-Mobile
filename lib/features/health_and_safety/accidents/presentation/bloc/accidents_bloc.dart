import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/auth/domain/usecases/get_access_token_usecase.dart';
import 'package:kmk/features/auth/domain/usecases/get_user_org_id.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_data_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/usecases/get_accidents_by_organization_usecase.dart';

part 'accidents_event.dart';
part 'accidents_state.dart';

class AccidentsBloc extends Bloc<AccidentsEvent, AccidentsState> {
  final GetAccidentsByOrganizationUsecase getAccidentsByOrganizationUsecase;
  final GetAccessTokenUseCase getAccessTokenUseCase;
  final GetUserOrgId getUserOrgId;

  AccidentsBloc({
    required this.getAccidentsByOrganizationUsecase,
    required this.getAccessTokenUseCase,
    required this.getUserOrgId,
  }) : super(AccidentsInitial()) {
    on<AccidentsByOrganizationFetched>(_onAccidentsByOrganizationFetched);
  }

  Future<void> _onAccidentsByOrganizationFetched(
    AccidentsByOrganizationFetched event,
    Emitter<AccidentsState> emit,
  ) async {
    emit(AccidentsLoading());

    final accessToken = getAccessTokenUseCase.call();

    // final orgId = getUserOrgId.call();
    final orgId = 'K1';

    final result = await getAccidentsByOrganizationUsecase.call(
      GetDataByOrganizationParams(
        accessToken: accessToken!,
        orgId: orgId!,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
      ThresholdParams(
        accessToken: accessToken,
        orgId: orgId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'hse',
      ),
    );

    result.fold((l) => emit(AccidentsFailure(errorMessage: l.message)), (r) {
      emit(AccidentsSuccess(orgId: orgId, data: r));
    });
  }
}
