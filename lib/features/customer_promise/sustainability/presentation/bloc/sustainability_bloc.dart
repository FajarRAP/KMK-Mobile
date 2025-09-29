import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/by_organization/sustainability_by_organization_entity.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/usecases/get_sustainability_by_organization_usecase.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/usecases/reorder_buckets_usecase.dart';
import '../../../../../core/di/injections.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';

part 'sustainability_event.dart';
part 'sustainability_state.dart';

class SustainabilityBloc
    extends Bloc<SustainabilityEvent, SustainabilityState> {
  final GetAccessTokenUseCase getAccessTokenUseCase;
  final GetSustainabilityByOrganizationUseCase
      getSustainabilityByOrganizationUseCase;
  final ReorderBucketsUseCase reorderBucketsUsecase;

  SustainabilityBloc({
    required this.getAccessTokenUseCase,
    required this.getSustainabilityByOrganizationUseCase,
    required this.reorderBucketsUsecase,
  }) : super(SustainabilityInitial()) {
    on<SustainabilityGetDataByOrganization>(
      _onSustainabilityGetDataByOrganization,
    );
  }

  Future<void> _onSustainabilityGetDataByOrganization(
    SustainabilityGetDataByOrganization event,
    Emitter<SustainabilityState> emit,
  ) async {
    emit(SustainabilityLoading());

    final accessToken = getAccessTokenUseCase.call(NoParams());
    String? accessToken;

    final accessTokenUseCase =
        await injection<GetAccessTokenUseCase>().call(NoParams());

    accessTokenUseCase.fold(
      (l) => null,
      (r) => accessToken = r,
    );

    final resultK1Either = await getSustainabilityByOrganizationUseCase.call(
      GetDataByOrganizationParams(
        accessToken: 'accessToken!',
        orgId: 'K1',
        startDate: event.startDate,
        endDate: event.endDate,
      ),
      ThresholdParams(
        accessToken: 'accessToken',
        orgId: 'K1',
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'sustainability',
      ),
    );

    final resultK6Either = await getSustainabilityByOrganizationUseCase.call(
      GetDataByOrganizationParams(
        accessToken: 'accessToken',
        orgId: 'K6',
        startDate: event.startDate,
        endDate: event.endDate,
      ),
      ThresholdParams(
        accessToken: 'accessToken',
        orgId: 'K6',
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'sustainability',
      ),
    );

    resultK1Either.fold(
      (failure) {
        emit(SustainabilityFailure(message: failure.message));
      },
      (dataK1) {
        resultK6Either.fold(
          (failure) {
            emit(SustainabilityFailure(message: failure.message));
          },
          (dataK6) {
            emit(SustainabilitySuccess(dataK1: dataK1, dataK6: dataK6));
          },
        );
      },
    );
  }
}
