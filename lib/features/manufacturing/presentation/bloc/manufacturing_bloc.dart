import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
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
    required GetCostBudgetByOrganizationUseCase
    getCostBudgetByOrganizationUseCase,
    required GetCostBudgetByCategoryUseCase getCostBudgetByCategoryUseCase,
    required this.organizationIds,
  }) : _getProductionByOrganizationUseCase = getProductionByOrganizationUseCase,
       _getProductionByBuildingUseCase = getProductionByBuildingUseCase,
       _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
       _getSettingRatioByOrganizationUseCase =
           getSettingRatioByOrganizationUseCase,
       _getSettingRatioByBuildingUseCase = getSettingRatioByBuildingUseCase,
       _getCostBudgetByOrganizationUseCase = getCostBudgetByOrganizationUseCase,
       _getCostBudgetByCategoryUseCase = getCostBudgetByCategoryUseCase,
       super(ManufacturingInitial()) {
    on<GetProductionByOrganizationEvent>(_onGetProductionByOrganizationEvent);
    on<GetProductionByBuildingEvent>(_onGetProductionByBuildingEvent);
    on<GetSettingRatioByOrganizationEvent>(
      _onGetSettingRatioByOrganizationEvent,
    );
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
  final GetCostBudgetByOrganizationUseCase _getCostBudgetByOrganizationUseCase;
  final GetCostBudgetByCategoryUseCase _getCostBudgetByCategoryUseCase;
  final List<String> organizationIds;

  Future<void> _onGetProductionByOrganizationEvent(
    GetProductionByOrganizationEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(const ProductionByOrganizationLoading());

    final datas =
        <
          (
            GetThresholdByCategoryUseCaseParams,
            GetProductionByOrganizationUseCaseParams,
          )
        >[];

    for (final organizationId in organizationIds) {
      final thresholdsParams = GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'production',
        boxKey: 'L1.PRODUCTION.$organizationId.THRESHOLD',
      );
      final resultParams = GetProductionByOrganizationUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      datas.add((thresholdsParams, resultParams));
    }

    final result = await Future.wait([
      for (final data in datas)
        (
          _getThresholdByCategoryUseCase(data.$1),
          _getProductionByOrganizationUseCase(data.$2),
        ).wait,
    ]);

    final combinedDatas = <(ThresholdEntity, ProductionByOrganizationEntity)>[];
    final failures = <Failure>[];

    for (var i = 0; i < organizationIds.length; i++) {
      final (thresholdsResult, dataResult) = result[i];
      final thresholds = thresholdsResult.getOrElse(() => []);
      final threshold = thresholds.getByName('production');

      if (threshold == ThresholdEntity.empty()) {
        failures.add(const NotFoundFailure(message: 'Data Not Found'));
        continue;
      }

      dataResult.fold(
        failures.add,
        (productions) => combinedDatas.add((threshold, productions)),
      );
    }

    if (failures.isNotEmpty) {
      final failureToEmit = failures.firstWhere(
        (f) => f is! NotFoundFailure,
        orElse: () => failures.first,
      );

      return emit(ProductionByOrganizationFailure(failure: failureToEmit));
    }

    emit(ProductionByOrganizationSuccess(datas: combinedDatas));
  }

  FutureOr<void> _onGetProductionByBuildingEvent(
    GetProductionByBuildingEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(const ProductionByBuildingLoading());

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

    final (thresholdResult, result) = await (
      _getThresholdByCategoryUseCase(getThresholdByCategoryUseCaseParams),
      _getProductionByBuildingUseCase(getProductionByOrganizationUseCaseParams),
    ).wait;

    thresholdResult.fold(
      (thresholdFailure) =>
          emit(ProductionByBuildingFailure(failure: thresholdFailure)),
      (thresholdList) {
        final threshold = thresholdList.getByName('production');

        if (threshold == ThresholdEntity.empty()) {
          return emit(
            const ProductionByBuildingFailure(failure: NotFoundFailure()),
          );
        }

        result.fold(
          (failure) => emit(ProductionByBuildingFailure(failure: failure)),
          (productionByBuilding) => productionByBuilding.isEmpty
              ? emit(
                  const ProductionByBuildingFailure(failure: NotFoundFailure()),
                )
              : emit(
                  ProductionByBuildingSuccess(
                    data: (threshold, productionByBuilding),
                  ),
                ),
        );
      },
    );
  }

  Future<void> _onGetSettingRatioByOrganizationEvent(
    GetSettingRatioByOrganizationEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(const SettingRatioByOrganizationLoading());

    final datas =
        <
          (
            GetThresholdByCategoryUseCaseParams,
            GetSettingRatioByOrganizationUseCaseParams,
          )
        >[];

    for (final organizationId in organizationIds) {
      final thresholdsParams = GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'setting ratio',
        boxKey: 'L1.SETTINGRATIO.$organizationId.THRESHOLD',
      );
      final resultParams = GetSettingRatioByOrganizationUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      datas.add((thresholdsParams, resultParams));
    }

    final result = await Future.wait([
      for (final data in datas)
        (
          _getThresholdByCategoryUseCase(data.$1),
          _getSettingRatioByOrganizationUseCase(data.$2),
        ).wait,
    ]);

    final combinedDatas =
        <(ThresholdEntity, SettingRatioByOrganizationEntity)>[];
    final failures = <Failure>[];

    for (var i = 0; i < organizationIds.length; i++) {
      final (thresholdsResult, dataResult) = result[i];
      final thresholds = thresholdsResult.getOrElse(() => []);
      final threshold = thresholds.getByName('setting ratio');

      if (threshold == ThresholdEntity.empty()) {
        failures.add(const NotFoundFailure(message: 'Data Not Found'));
        continue;
      }

      dataResult.fold(failures.add, (settingRatio) {
        settingRatio.buildings.sort((a, b) {
          if (a.building.toLowerCase() == 'cvs') return 1;
          if (b.building.toLowerCase() == 'cvs') return -1;
          return 0;
        });

        combinedDatas.add((threshold, settingRatio));
      });
    }

    if (failures.isNotEmpty) {
      final failureToEmit = failures.firstWhere(
        (f) => f is! NotFoundFailure,
        orElse: () => failures.first,
      );

      return emit(SettingRatioByOrganizationFailure(failure: failureToEmit));
    }

    emit(SettingRatioByOrganizationSuccess(datas: combinedDatas));
  }

  Future<void> _onGetSettingRatioByBuildingEvent(
    GetSettingRatioByBuildingEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(const SettingRatioByBuildingLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'setting ratio',
      boxKey: 'L2.SETTINGRATIO.${event.organizationId}.THRESHOLD',
    );

    final resultParams = GetSettingRatioByBuildingUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      building: event.building,
    );

    final (thresholdResult, result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _getSettingRatioByBuildingUseCase(resultParams),
    ).wait;

    thresholdResult.fold(
      (thresholdFailure) =>
          emit(SettingRatioByBuildingFailure(failure: thresholdFailure)),
      (thresholdList) {
        final threshold = thresholdList.getByName('setting ratio');

        if (threshold == ThresholdEntity.empty()) {
          return emit(
            const SettingRatioByBuildingFailure(failure: NotFoundFailure()),
          );
        }

        result.fold(
          (failure) => emit(SettingRatioByBuildingFailure(failure: failure)),
          (settingRatioByBuildings) => settingRatioByBuildings.isEmpty
              ? emit(
                  const SettingRatioByBuildingFailure(
                    failure: NotFoundFailure(),
                  ),
                )
              : emit(
                  SettingRatioByBuildingSuccess(
                    data: (threshold, settingRatioByBuildings),
                  ),
                ),
        );
      },
    );
  }

  Future<void> _onGetCostBudgetByOrganizationEvent(
    GetCostBudgetByOrganizationEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(const GetCostBudgetByOrganizationLoading());

    final datas =
        <
          (
            GetThresholdByCategoryUseCaseParams,
            GetCostBudgetByOrganizationUseCaseParams,
          )
        >[];

    for (final organizationId in organizationIds) {
      final thresholdsParams = GetThresholdByCategoryUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
        category: 'cost and budget',
        boxKey: 'L1.COSTBUDGET.$organizationId.THRESHOLD',
      );
      final costBudgetParams = GetCostBudgetByOrganizationUseCaseParams(
        organizationId: organizationId,
        startDate: event.startDate,
        endDate: event.endDate,
      );
      datas.add((thresholdsParams, costBudgetParams));
    }

    final result = await Future.wait([
      for (final data in datas)
        (
          _getThresholdByCategoryUseCase(data.$1),
          _getCostBudgetByOrganizationUseCase(data.$2),
        ).wait,
    ]);

    final combinedDatas = <(ThresholdEntity, List<CostBudgetEntity>)>[];
    final failures = <Failure>[];

    for (var i = 0; i < organizationIds.length; i++) {
      final (thresholdsResult, costBudgetsResult) = result[i];
      final thresholds = thresholdsResult.getOrElse(() => []);
      final threshold = thresholds.getByName('cost and budget');

      if (threshold == ThresholdEntity.empty()) {
        failures.add(const NotFoundFailure());
        continue;
      }

      costBudgetsResult.fold(
        failures.add,
        (costBudgets) => combinedDatas.add((threshold, costBudgets)),
      );
    }

    if (failures.isNotEmpty) {
      final failureToEmit = failures.firstWhere(
        (f) => f is! NotFoundFailure,
        orElse: () => failures.first,
      );

      return emit(GetCostBudgetByOrganizationFailure(failure: failureToEmit));
    }

    emit(GetCostBudgetByOrganizationSuccess(datas: combinedDatas));
  }

  Future<void> _onGetCostBudgetByCategoryEvent(
    GetCostBudgetByCategoryEvent event,
    Emitter<ManufacturingState> emit,
  ) async {
    emit(const GetCostBudgetByCategoryLoading());

    final thresholdParams = GetThresholdByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: 'cost and budget',
      boxKey: 'L2.COSTBUDGET.${event.organizationId}.THRESHOLD',
    );

    final resultParams = GetCostBudgetByCategoryUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: event.category,
    );

    final (thresholdResult, result) = await (
      _getThresholdByCategoryUseCase(thresholdParams),
      _getCostBudgetByCategoryUseCase(resultParams),
    ).wait;

    thresholdResult.fold(
      (thresholdFailure) =>
          emit(GetCostBudgetByCategoryFailure(failure: thresholdFailure)),
      (thresholdList) {
        final threshold = thresholdList.getByName('cost and budget');

        if (threshold == ThresholdEntity.empty()) {
          return emit(
            const GetCostBudgetByCategoryFailure(failure: NotFoundFailure()),
          );
        }

        result.fold(
          (failure) => emit(GetCostBudgetByCategoryFailure(failure: failure)),
          (costBudgets) => costBudgets.isEmpty
              ? emit(
                  const GetCostBudgetByCategoryFailure(
                    failure: NotFoundFailure(),
                  ),
                )
              : emit(
                  GetCostBudgetByCategorySuccess(
                    data: (threshold, costBudgets),
                  ),
                ),
        );
      },
    );
  }
}
