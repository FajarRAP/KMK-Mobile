import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/features/manufacturing/production/domain/entities/production_by_building_entity.dart';
import 'package:kmk/features/manufacturing/production/domain/usecases/get_production_by_building_usecase.dart';

import '../../../../auth/domain/usecases/get_access_token_usecase.dart';
import '../../../../auth/domain/usecases/get_user_org_id.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../../domain/usecases/get_production_by_organization_usecase.dart';

part 'production_event.dart';
part 'production_state.dart';

class ProductionBloc extends Bloc<ProductionEvent, ProductionState> {
  final GetProductionByOrganizationUseCase getProductionByOrganizationUseCase;
  final GetProductionByBuildingUseCase getProductionByBuildingUseCase;
  final GetAccessTokenUseCase getAccessTokenUseCase;
  final GetUserOrgId getUserOrgId;

  ProductionBloc({
    required this.getProductionByOrganizationUseCase,
    required this.getProductionByBuildingUseCase,
    required this.getAccessTokenUseCase,
    required this.getUserOrgId,
  }) : super(ProductionInitial()) {
    on<ProductionByOrganizationFetched>(_onProductionDataFetched);
    on<ProductionByBuildingFetched>(_onProductionByBuildingFetched);
  }

  Future<void> _onProductionDataFetched(
    ProductionByOrganizationFetched event,
    Emitter<ProductionState> emit,
  ) async {
    emit(ProductionByOrganizationLoading());

    final accessToken = getAccessTokenUseCase.call();

    // final orgId = getUserOrgId.call();
    const orgId = 'K1';

    final result = await getProductionByOrganizationUseCase.call(
      accessToken!,
      orgId!,
      event.startDate,
      event.endDate,
    );

    result.fold(
      (failure) =>
          emit(ProductionByOrganizationFailure(errorMessage: failure.message)),
      (production) => emit(
        ProductionByOrganizationSuccess(orgId: orgId, production: production),
      ),
    );
  }

  Future<void> _onProductionByBuildingFetched(
    ProductionByBuildingFetched event,
    Emitter<ProductionState> emit,
  ) async {
    emit(ProductionByBuildingLoading());

    final accessToken = getAccessTokenUseCase.call();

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
