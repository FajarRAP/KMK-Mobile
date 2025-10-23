import 'dart:async';
import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/cost_budget_entity.dart';
import '../../domain/entities/production_by_building_entity.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../domain/usecases/get_cost_budget_by_category_use_case.dart';
import '../../domain/usecases/get_cost_budget_by_organization_use_case.dart';
import '../../domain/usecases/get_production_by_building_use_case .dart';
import '../../domain/usecases/get_production_by_organization_use_case.dart';
import '../../domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../domain/usecases/get_setting_ratio_threshold_use_case.dart';

part 'manufacturing_event.dart';
part 'manufacturing_state.dart';

class ManufacturingBloc extends Bloc<ManufacturingEvent, ManufacturingState> {
  ManufacturingBloc({
    required GetProductionByOrganizationUseCase
        getProductionByOrganizationUseCase,
    required GetProductionByBuildingUseCase getProductionByBuildingUseCase,
    required GetThresholdByCategoryUseCase getThresholdByCategoryUseCase,
    required GetSettingRatioByOrganizationUseCase
        getSettingRatioByOrganizationUseCase,
    required GetSettingRatioByBuildingUseCase getSettingRatioByBuildingUseCase,
    required GetSettingRatioThresholdUseCase getSettingRatioThresholdUseCase,
    required GetCostBudgetByOrganizationUseCase
        getCostBudgetByOrganizationUseCase,
    required GetCostBudgetByCategoryUseCase getCostBudgetByCategoryUseCase,
  })  : _getProductionByOrganizationUseCase =
            getProductionByOrganizationUseCase,
        _getProductionByBuildingUseCase = getProductionByBuildingUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        _getSettingRatioByOrganizationUseCase =
            getSettingRatioByOrganizationUseCase,
        _getSettingRatioByBuildingUseCase = getSettingRatioByBuildingUseCase,
        _getSettingRatioThresholdUseCase = getSettingRatioThresholdUseCase,
        _getCostBudgetByOrganizationUseCase =
            getCostBudgetByOrganizationUseCase,
        _getCostBudgetByCategoryUseCase = getCostBudgetByCategoryUseCase,
        super(ManufacturingInitial()) {
    on<GetProductionByOrganizationEvent>(_onGetProductionByOrganizationEvent);
    on<GetProductionByBuildingEvent>(_onGetProductionByBuildingEvent);
    on<GetSettingRatioByOrganizationEvent>(
        _onGetSettingRatioByOrganizationEvent);
    on<GetSettingRatioByBuildingEvent>(_onGetSettingRatioByBuildingEvent);
    on<GetCostBudgetByOrganizationEvent>(_onGetCostBudgetByOrganizationEvent);
    on<GetCostBudgetByCategoryEvent>(_onGetCostBudgetByCategoryEvent);
  }

  final GetProductionByOrganizationUseCase _getProductionByOrganizationUseCase;
  final GetProductionByBuildingUseCase _getProductionByBuildingUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;
  final GetSettingRatioByOrganizationUseCase
      _getSettingRatioByOrganizationUseCase;
  final GetSettingRatioByBuildingUseCase _getSettingRatioByBuildingUseCase;
  final GetSettingRatioThresholdUseCase _getSettingRatioThresholdUseCase;
  final GetCostBudgetByOrganizationUseCase _getCostBudgetByOrganizationUseCase;
  final GetCostBudgetByCategoryUseCase _getCostBudgetByCategoryUseCase;

  final _productionByOrganizationSummaries = <ProductionByOrganizationEntity>[];
  final _thresholdSummaries = <ThresholdEntity>[];
  final _settingRatioByOrganizationSummaries =
      <SettingRatioByOrganizationEntity>[];

  Future<void> _onGetProductionByOrganizationEvent(
    GetProductionByOrganizationEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(ProductionByOrganizationLoading());

    final getProductionByOrganizationUseCaseParams =
        GetProductionByOrganizationUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final getThresholdByCategoryUseCaseParams =
        GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'production',
      boxKey: 'L1.PRODUCTION.${event.organizationId}.THRESHOLD',
    );

    final (productionByOrganizationEither, productionThresholdEither) = await (
      _getProductionByOrganizationUseCase(
          getProductionByOrganizationUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    productionByOrganizationEither.fold(
      (failure) => emit(ProductionByOrganizationFailure(failure: failure)),
      (productionByOrganization) {
        productionThresholdEither.fold(
          (failure) => emit(ProductionByOrganizationFailure(failure: failure)),
          (productionThreshold) {
            if (_productionByOrganizationSummaries.length == 1) {
              emit(
                ProductionByOrganizationSuccess(
                  productionByOrganization: List.from(
                    _productionByOrganizationSummaries
                      ..add(productionByOrganization),
                  ),
                  productionThreshold: List.from(
                    _thresholdSummaries..add(productionThreshold.first),
                  ),
                ),
              );
            } else {
              _productionByOrganizationSummaries
                ..clear()
                ..add(productionByOrganization);

              _thresholdSummaries
                ..clear()
                ..add(productionThreshold.first);
            }
          },
        );
      },
    );
  }

  FutureOr<void> _onGetProductionByBuildingEvent(
    GetProductionByBuildingEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(ProductionByBuildingLoading());

    final getProductionByOrganizationUseCaseParams =
        GetProductionByBuildingUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      building: event.building,
    );

    final getThresholdByCategoryUseCaseParams =
        GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'production',
      boxKey: 'L2.PRODUCTION.${event.organizationId}.THRESHOLD',
    );

    final (productionByBuildingEither, productionThresholdEither) = await (
      _getProductionByBuildingUseCase(getProductionByOrganizationUseCaseParams),
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
    ).wait;

    productionByBuildingEither.fold(
      (failure) => emit(ProductionByBuildingFailure(failure: failure)),
      (productionByBuilding) {
        productionThresholdEither.fold(
          (failure) => emit(ProductionByBuildingFailure(failure: failure)),
          (productionThreshold) {
            emit(ProductionByBuildingSuccess(
              productionByBuilding: productionByBuilding,
              productionThreshold: productionThreshold.first,
            ));
          },
        );
      },
    );
  }

  Future<void> _onGetSettingRatioByOrganizationEvent(
    GetSettingRatioByOrganizationEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(SettingRatioByOrganizationLoading());

    final getSettingRatioByOrganizationUseCaseParams =
        GetSettingRatioByOrganizationUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final getSettingRatioThresholdUseCaseParams =
        GetSettingRatioThresholdUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'setting ratio',
    );

    final (
      settingRatioByOrganizationEither,
      settingRatioByOrganizationThresholdEither
    ) = await (
      _getSettingRatioByOrganizationUseCase(
          getSettingRatioByOrganizationUseCaseParams),
      _getSettingRatioThresholdUseCase(getSettingRatioThresholdUseCaseParams),
    ).wait;

    settingRatioByOrganizationEither.fold(
      (failure) {
        emit(SettingRatioByOrganizationFailure(errorMessage: failure.message));
      },
      (settingRatioByOrganizations) {
        settingRatioByOrganizationThresholdEither.fold(
          (failure) {
            emit(
              SettingRatioByOrganizationFailure(errorMessage: failure.message),
            );
          },
          (settingRatioByOrganizationThreshold) {
            if (_settingRatioByOrganizationSummaries.length == 1) {
              emit(
                SettingRatioByOrganizationLoaded(
                  settingRatioByOrganizations: List.from(
                    _settingRatioByOrganizationSummaries
                      ..add(settingRatioByOrganizations),
                  ),
                  settingRatioThresholds: List.from(
                    _thresholdSummaries
                      ..add(settingRatioByOrganizationThreshold),
                  ),
                ),
              );
            } else {
              _settingRatioByOrganizationSummaries
                ..clear()
                ..add(settingRatioByOrganizations);

              _thresholdSummaries
                ..clear()
                ..add(settingRatioByOrganizationThreshold);
            }
          },
        );
      },
    );
  }

  Future<void> _onGetSettingRatioByBuildingEvent(
    GetSettingRatioByBuildingEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(SettingRatioByBuildingLoading());

    final getSettingRatioByBuildingUseCaseParams =
        GetSettingRatioByBuildingUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      building: event.building,
    );

    final getSettingRatioThresholdUseCaseParams =
        GetSettingRatioThresholdUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'setting ratio',
    );

    final (
      settingRatioByBuildingEither,
      settingRatioByBuildingThresholdEither
    ) = await (
      _getSettingRatioByBuildingUseCase(getSettingRatioByBuildingUseCaseParams),
      _getSettingRatioThresholdUseCase(getSettingRatioThresholdUseCaseParams),
    ).wait;

    settingRatioByBuildingEither.fold(
      (failure) =>
          emit(SettingRatioByBuildingFailure(errorMessage: failure.message)),
      (settingRatioByBuildings) {
        settingRatioByBuildingThresholdEither.fold(
          (failure) => emit(
            SettingRatioByBuildingFailure(errorMessage: failure.message),
          ),
          (settingRatioByOrganizationThreshold) {
            emit(SettingRatioByBuildingLoaded(
              settingRatioByBuildings: settingRatioByBuildings,
              settingRatioThreshold: settingRatioByOrganizationThreshold,
            ));
          },
        );
      },
    );
  }

  Future<void> _onGetCostBudgetByOrganizationEvent(
    GetCostBudgetByOrganizationEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(GetCostBudgetByOrganizationLoading());

    final organizationIds = ['K1', 'K6'];

    final Map<String, List<CostBudgetEntity>> allCostBudgets = {};
    final Map<String, ThresholdEntity> allThresholds = {};

    await Future.wait(organizationIds.map((organizationId) async {
      final (costBudgetsResult, thresholdsResult) = await (
        _getCostBudgetByOrganizationUseCase(
          GetCostBudgetByOrganizationUseCaseParams(
            organizationId: organizationId,
            startDate: event.startDate,
            endDate: event.endDate,
          ),
        ),
        _getThresholdByCategoryUseCase(
          GetThresholdByCategoryUseCaseParams(
            organizationId: organizationId,
            startDate: event.startDate,
            endDate: event.endDate,
            category: 'cost and budget',
            boxKey: 'L1.PRODUCTION.$organizationId.THRESHOLD',
          ),
        ),
      ).wait;

      thresholdsResult.fold(
        (failure) {
          emit(GetCostBudgetByOrganizationFailure(
            failure: failure,
          ));
        },
        (thresholds) {
          allThresholds[organizationId] = thresholds.first;
        },
      );

      costBudgetsResult.fold(
        (failure) {
          emit(GetCostBudgetByOrganizationFailure(
            failure: failure,
          ));
        },
        (costBudgets) {
          allCostBudgets[organizationId] = costBudgets;
        },
      );
    }));

    log('allCostBudgets: $allCostBudgets');
    log('allThresholds: $allThresholds');

    if (allCostBudgets.isNotEmpty && allThresholds.isNotEmpty) {
      emit(GetCostBudgetByOrganizationSuccess(
        allCostBudgets: allCostBudgets,
        allThresholds: allThresholds,
      ));
    }
  }

  Future<void> _onGetCostBudgetByCategoryEvent(
    GetCostBudgetByCategoryEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(GetCostBudgetByCategoryLoading());

    final (costBudgets, thresholds) = await (
      _getCostBudgetByCategoryUseCase(
        GetCostBudgetByCategoryUseCaseParams(
          organizationId: event.organizationId,
          startDate: event.startDate,
          endDate: event.endDate,
          category: event.category,
        ),
      ),
      _getThresholdByCategoryUseCase(
        GetThresholdByCategoryUseCaseParams(
          organizationId: event.organizationId,
          startDate: event.startDate,
          endDate: event.endDate,
          category: 'cost and budget',
          boxKey: 'L2.PRODUCTION.${event.organizationId}.THRESHOLD',
        ),
      ),
    ).wait;

    ThresholdEntity? threshold;
    thresholds.fold(
      (failure) {
        emit(GetCostBudgetByCategoryFailure(failure: failure));
      },
      (thresholds) {
        threshold = thresholds.first;
      },
    );

    costBudgets.fold(
      (failure) {
        emit(GetCostBudgetByCategoryFailure(failure: failure));
      },
      (costBudgets) {
        if (threshold != null) {
          emit(GetCostBudgetByCategorySuccess(
            costBudgets: costBudgets,
            threshold: threshold!,
          ));
        }
      },
    );
  }
}
