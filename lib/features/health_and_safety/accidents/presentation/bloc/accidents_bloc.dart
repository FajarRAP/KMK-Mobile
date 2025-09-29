import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/auth/domain/usecases/get_access_token_use_case.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_data_entity.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/usecases/get_accidents_by_organization_usecase.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../../core/di/injections.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';

import '../../../../../core/di/injections.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';

part 'accidents_event.dart';
part 'accidents_state.dart';

class AccidentsBloc extends Bloc<AccidentsEvent, AccidentsState> {
  final GetAccidentsByOrganizationUsecase getAccidentsByOrganizationUsecase;
  final GetAccessTokenUseCase getAccessTokenUseCase;

  AccidentsBloc({
    required this.getAccidentsByOrganizationUsecase,
    required this.getAccessTokenUseCase,
  }) : super(AccidentsInitial()) {
    on<AccidentsByOrganizationFetched>(_onAccidentsByOrganizationFetched);
  }

  Future<void> _onAccidentsByOrganizationFetched(
    AccidentsByOrganizationFetched event,
    Emitter<AccidentsState> emit,
  ) async {
    String? accessToken;
    emit(AccidentsLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());

    accessTokenResult.fold((_) => _, (result) => accessToken = result);

    final result = await getAccidentsByOrganizationUsecase.call(
      GetDataByOrganizationParams(
        accessToken: accessToken,
        orgId: event.user.organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
      ThresholdParams(
        accessToken: accessToken,
        orgId: event.user.organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'hse',
      ),
    );

    result.fold((l) => emit(AccidentsFailure(errorMessage: l.message)), (r) {
      emit(AccidentsSuccess(orgId: event.user.organizationId, data: r));
    });
  }
}
