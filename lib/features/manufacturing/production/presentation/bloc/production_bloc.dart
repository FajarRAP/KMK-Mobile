import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_by_building_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/usecases/get_production_by_building_usecase.dart';

import '../../../../../core/params/params.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';
// import '../../../../auth/domain/usecases/get_user_org_id.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../../domain/usecases/get_production_by_organization_usecase.dart';

part 'production_event.dart';
part 'production_state.dart';

class ProductionBloc extends Bloc<ProductionEvent, ProductionState> {
  final GetProductionByOrganizationUseCase getProductionByOrganizationUseCase;
  final GetProductionByBuildingUseCase getProductionByBuildingUseCase;
  final GetAccessTokenUseCase getAccessTokenUseCase;
  // final GetUserOrgId getUserOrgId;

  ProductionBloc({
    required this.getProductionByOrganizationUseCase,
    required this.getProductionByBuildingUseCase,
    required this.getAccessTokenUseCase,
    // required this.getUserOrgId,
  }) : super(ProductionInitial()) {
    on<ProductionByOrganizationFetched>(_onProductionDataFetched);
    on<ProductionByBuildingFetched>(_onProductionByBuildingFetched);
  }

  Future<void> _onProductionDataFetched(
    ProductionByOrganizationFetched event,
    Emitter<ProductionState> emit,
  ) async {
    String? accessToken;
    emit(ProductionByOrganizationLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());
    accessTokenResult.fold(
      (failure) =>
          emit(ProductionByOrganizationFailure(errorMessage: failure.message)),
      (token) => accessToken = token,
    );

    // final orgId = getUserOrgId.call();

    final result = await getProductionByOrganizationUseCase.call(
      accessToken!,
      event.user.organizationId,
      event.startDate,
      event.endDate,
    );

    result.fold(
      (failure) =>
          emit(ProductionByOrganizationFailure(errorMessage: failure.message)),
      (production) => emit(
        ProductionByOrganizationSuccess(
            orgId: event.user.organizationId, production: production),
      ),
    );
  }

  Future<void> _onProductionByBuildingFetched(
    ProductionByBuildingFetched event,
    Emitter<ProductionState> emit,
  ) async {
    String? accessToken;
    emit(ProductionByBuildingLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());
    accessTokenResult.fold(
      (failure) =>
          emit(ProductionByBuildingFailure(errorMessage: failure.message)),
      (token) => accessToken = token,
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
