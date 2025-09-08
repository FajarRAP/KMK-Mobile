import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/params/params.dart';
import '../../../../auth/domain/usecases/get_access_token_usecase.dart';
import '../../../../auth/domain/usecases/get_user_org_id.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/usecases/get_mi_score_usecase.dart';

part 'costing_mi_score_event.dart';
part 'costing_mi_score_state.dart';

class CostingMiScoreBloc
    extends Bloc<CostingMiScoreEvent, CostingMiScoreState> {
  CostingMiScoreBloc() : super(CostingMiScoreInitial()) {
    on<GetDataMiScore>(_onGetDataMiScore);
  }

  Future<void> _onGetDataMiScore(
    GetDataMiScore event,
    Emitter<CostingMiScoreState> emit,
  ) async {
    emit(CostingMiScoreLoading());

    final accessToken = injection<GetAccessTokenUseCase>().call();
    final orgId = injection<GetUserOrgId>().call();
    final miScore = await injection<GetMiScoreUseCase>().call(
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
        category: 'mi score',
      ),
    );

    miScore.fold(
      (failure) {
        emit(CostingMiScoreFailure(message: failure.message));
      },
      (data) {
        emit(CostingMiScoreSuccess(data: data));
      },
    );
  }
}
