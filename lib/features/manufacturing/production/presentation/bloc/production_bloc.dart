import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_by_building_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/usecases/get_production_by_building_usecase.dart';

import '../../../../../core/di/injections.dart';
import '../../../../../core/params/params.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../../domain/usecases/get_production_by_organization_usecase.dart';

part 'production_event.dart';
part 'production_state.dart';

class ProductionBloc extends Bloc<ProductionEvent, ProductionState> {
  final GetProductionByOrganizationUseCase getProductionByOrganizationUseCase;
  final GetProductionByBuildingUseCase getProductionByBuildingUseCase;

  ProductionBloc({
    required this.getProductionByOrganizationUseCase,
    required this.getProductionByBuildingUseCase,
  }) : super(ProductionInitial()) {
    on<ProductionByOrganizationFetched>(_onProductionDataFetched);
    on<ProductionByBuildingFetched>(_onProductionByBuildingFetched);
  }

  Future<void> _onProductionDataFetched(
    ProductionByOrganizationFetched event,
    Emitter<ProductionState> emit,
  ) async {
    emit(ProductionByOrganizationLoading());

    String? accessToken;

    final accessTokenUseCase =
        await injection<GetAccessTokenUseCase>().call(NoParams());

    accessTokenUseCase.fold(
      (l) => null,
      (r) => accessToken = r,
    );

    final result = await getProductionByOrganizationUseCase.call(
      accessToken!,
      event.userEntity.organizationId,
      event.startDate,
      event.endDate,
    );

    result.fold(
      (failure) =>
          emit(ProductionByOrganizationFailure(errorMessage: failure.message)),
      (production) => emit(
        ProductionByOrganizationSuccess(
            orgId: event.userEntity.organizationId, production: production),
      ),
    );
  }

  Future<void> _onProductionByBuildingFetched(
    ProductionByBuildingFetched event,
    Emitter<ProductionState> emit,
  ) async {
    emit(ProductionByBuildingLoading());

    String? accessToken;

    final accessTokenUseCase =
        await injection<GetAccessTokenUseCase>().call(NoParams());

    accessTokenUseCase.fold(
      (l) => null,
      (r) => accessToken = r,
    );

    final result = await getProductionByBuildingUseCase.call(
      accessToken!,
      event.orgId,
      event.startDate,
      event.endDate,
      event.building,
    );

    result.fold(
      (failure) =>
          emit(ProductionByBuildingFailure(errorMessage: failure.message)),
      (production) => emit(ProductionByBuildingSuccess(production: production)),
    );
  }
}
