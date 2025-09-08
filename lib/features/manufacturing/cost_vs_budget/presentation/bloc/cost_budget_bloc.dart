import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../auth/domain/usecases/get_access_token_usecase.dart';
import '../../../../auth/domain/usecases/get_user_org_id.dart';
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
  final GetUserOrgId getUserOrgId;

  CostBudgetBloc({
    required this.getCostBudgetByOrganizationUseCase,
    required this.getCostBudgetByCategoryUseCase,
    required this.getAccessTokenUseCase,
    required this.getUserOrgId,
  }) : super(CostBudgetInitial()) {
    on<CostBudgetByOrganizationFetched>(_onCostBudgetByOrganizationFetched);
    on<CostBudgetByCategoryFetched>(_onCostBudgetByCategoryFetched);
  }

  Future<void> _onCostBudgetByOrganizationFetched(
    CostBudgetByOrganizationFetched event,
    Emitter<CostBudgetState> emit,
  ) async {
    emit(CostBudgetByOrganizationLoading());

    final accessToken = getAccessTokenUseCase.call();

    // final orgId = getUserOrgId.call();
    final orgId = 'K1';

    final result = await getCostBudgetByOrganizationUseCase.call(
      accessToken!,
      orgId!,
      event.startDate,
      event.endDate,
    );

    result.fold(
      (failure) =>
          emit(CostBudgetByOrganizationFailure(errorMessage: failure.message)),
      (costBudgetByOrganization) => emit(
        CostBudgetByOrganizationSuccess(
          orgId: orgId,
          costBudgetByOrganization: costBudgetByOrganization,
        ),
      ),
    );
  }

  Future<void> _onCostBudgetByCategoryFetched(
    CostBudgetByCategoryFetched event,
    Emitter<CostBudgetState> emit,
  ) async {
    emit(CostBudgetByCategoryLoading());

    final accessToken = getAccessTokenUseCase.call();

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
