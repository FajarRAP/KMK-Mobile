import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/params/params.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';
// import '../../../../auth/domain/usecases/get_user_org_id.dart';
import '../../domain/entities/cost_budget_by_category_entity.dart';
import '../../domain/entities/cost_budget_by_organization_entity.dart';
import '../../domain/usecases/get_cost_budget_by_category.dart';
import '../../domain/usecases/get_cost_budget_by_organization_usecase.dart';

part 'cost_budget_event.dart';
part 'cost_budget_state.dart';

class CostBudgetBloc extends Bloc<CostBudgetEvent, CostBudgetState> {
  final GetCostBudgetByOrganizationUseCase getCostBudgetByOrganizationUseCase;
  final GetCostBudgetByCategoryUseCase getCostBudgetByCategoryUseCase;
  final GetAccessTokenUseCase getAccessTokenUseCase;
  // final GetUserOrgId getUserOrgId;

  CostBudgetBloc({
    required this.getCostBudgetByOrganizationUseCase,
    required this.getCostBudgetByCategoryUseCase,
    required this.getAccessTokenUseCase,
    // required this.getUserOrgId,
  }) : super(CostBudgetInitial()) {
    on<CostBudgetByOrganizationFetched>(_onCostBudgetByOrganizationFetched);
    on<CostBudgetByCategoryFetched>(_onCostBudgetByCategoryFetched);
  }

  Future<void> _onCostBudgetByOrganizationFetched(
    CostBudgetByOrganizationFetched event,
    Emitter<CostBudgetState> emit,
  ) async {
    String? accessToken;
    emit(CostBudgetByOrganizationLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());
    accessTokenResult.fold(
      (failure) =>
          emit(CostBudgetByOrganizationFailure(errorMessage: failure.message)),
      (token) => accessToken = token,
    );
    // final orgId = getUserOrgId.call();

    final result = await getCostBudgetByOrganizationUseCase.call(
      accessToken!,
      event.user.organizationId,
      event.startDate,
      event.endDate,
    );

    result.fold(
      (failure) =>
          emit(CostBudgetByOrganizationFailure(errorMessage: failure.message)),
      (costBudgetByOrganization) => emit(
        CostBudgetByOrganizationSuccess(
          orgId: event.user.organizationId,
          costBudgetByOrganization: costBudgetByOrganization,
        ),
      ),
    );
  }

  Future<void> _onCostBudgetByCategoryFetched(
    CostBudgetByCategoryFetched event,
    Emitter<CostBudgetState> emit,
  ) async {
    String? accessToken;
    emit(CostBudgetByCategoryLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());
    accessTokenResult.fold(
      (failure) =>
          emit(CostBudgetByCategoryFailure(errorMessage: failure.message)),
      (token) => accessToken = token,
    );

    final result = await getCostBudgetByCategoryUseCase.call(
      accessToken!,
      event.orgId,
      event.startDate,
      event.endDate,
      event.category,
    );

    result.fold(
      (failure) =>
          emit(CostBudgetByCategoryFailure(errorMessage: failure.message)),
      (costBudgetByCategory) => emit(
        CostBudgetByCategorySuccess(costBudgetByCategory: costBudgetByCategory),
      ),
    );
  }
}
