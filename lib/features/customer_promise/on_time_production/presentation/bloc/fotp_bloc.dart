import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../core/error/failure.dart';
import '../../../../../core/params/params.dart';
import '../../domain/entities/fotp_by_org_entity.dart';
import '../../domain/use_case/get_fotp_by_org_use_case.dart';
import '../../domain/use_case/get_fotp_thresholds_use_case.dart';

part 'fotp_event.dart';
part 'fotp_state.dart';

class FotpBloc extends Bloc<FotpEvent, FotpState> {
  FotpBloc() : super(FotpInitial()) {
    on<GetFotpByOrg>(_onGetFotpByOrg);
  }

  Future<void> _onGetFotpByOrg(
    GetFotpByOrg event,
    Emitter<FotpState> emit,
  ) async {
    emit(FotpLoading());

    final results = await Future.wait([
      // K1
      injection<GetFotpByOrgUseCase>().call(
        GetDataByOrganizationParams(
          orgId: 'K1',
          startDate: event.startDate,
          endDate: event.endDate,
        ),
      ),
      injection<GetFotpThresholdsUseCase>().call(
        ThresholdParams(
          orgId: 'K1',
          startDate: event.startDate,
          endDate: event.endDate,
          category: 'fotp',
        ),
      ),

      // K6,
      injection<GetFotpByOrgUseCase>().call(
        GetDataByOrganizationParams(
          orgId: 'K6',
          startDate: event.startDate,
          endDate: event.endDate,
        ),
      ),
      injection<GetFotpThresholdsUseCase>().call(
        ThresholdParams(
          orgId: 'K6',
          startDate: event.startDate,
          endDate: event.endDate,
          category: 'fotp',
        ),
      ),
    ]);

    final k1FotpsEither = results[0] as Either<Failure, List<FotpByOrgEntity>>;
    final k1FotpThresholdsEither =
        results[1] as Either<Failure, List<ThresholdEntity>>;
    final k6FotpsEither = results[2] as Either<Failure, List<FotpByOrgEntity>>;
    final k6FotpThresholdsEither =
        results[3] as Either<Failure, List<ThresholdEntity>>;

    k1FotpsEither.fold(
      (failure) => emit(FotpError(message: failure.message)),
      (k1Fotps) {
        k1FotpThresholdsEither.fold(
          (failure) => emit(FotpError(message: failure.message)),
          (k1FotpThresholds) {
            k6FotpsEither.fold(
              (failure) => emit(FotpError(message: failure.message)),
              (k6Fotps) {
                k6FotpThresholdsEither.fold(
                  (failure) => emit(FotpError(message: failure.message)),
                  (k6FotpThresholds) {
                    emit(FotpLoaded(
                      k1FotpsData: k1Fotps,
                      k1ThresholdsData: k1FotpThresholds,
                      k6FotpsData: k6Fotps,
                      k6ThresholdsData: k6FotpThresholds,
                    ));
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
