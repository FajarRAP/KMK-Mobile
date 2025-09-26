import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../../domain/usecases/get_costing_mi_score_bucket_color_usecase.dart';
import '../../domain/usecases/get_costing_mi_score_usecase.dart';

part 'costing_mi_score_event.dart';
part 'costing_mi_score_state.dart';

class CostingMiScoreBloc
    extends Bloc<CostingMiScoreEvent, CostingMiScoreState> {
  CostingMiScoreBloc() : super(CostingMiScoreInitial()) {
    on<GetDataMiScoreEvent>(_onGetDataMiScoreEvent);
  }

  Future<void> _onGetDataMiScoreEvent(
    GetDataMiScoreEvent event,
    Emitter<CostingMiScoreState> emit,
  ) async {
    emit(CostingMiScoreLoading());

    String? accessToken;

    final accessTokenUseCase =
        await injection<GetAccessTokenUseCase>().call(NoParams());

    accessTokenUseCase.fold(
      (l) => null,
      (r) => accessToken = r,
    );

    final getDataParams = GetDataByOrganizationParams(
      accessToken: accessToken!,
      orgId: event.userEntity.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final thresholdParams = ThresholdParams(
      accessToken: accessToken,
      orgId: event.userEntity.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'mi score',
    );

    final results = await Future.wait([
      injection<GetCostingMiScoreUseCase>()
          .call(getDataParams, thresholdParams),
      injection<GetCostingMiScoreBucketColorUsecCase>()
          .call(getDataParams, thresholdParams),
    ]);

    final miScore = results[0] as Either<Failure, List<CostingMiScoreEntity>>;
    final bucketColor = results[1] as Either<Failure, String>;

    miScore.fold(
      (failure) {
        emit(CostingMiScoreFailure(message: failure.message));
      },
      (data) {
        bucketColor.fold(
          (failure) => emit(CostingMiScoreFailure(message: failure.message)),
          (bucketColor) {
            emit(CostingMiScoreSuccess(bucketColor: bucketColor, data: data));
          },
        );
      },
    );
  }
}
