import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entities/production_by_building_entity.dart';
import '../../domain/entities/production_by_organization_entity.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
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
  })  : _getProductionByOrganizationUseCase =
            getProductionByOrganizationUseCase,
        _getProductionByBuildingUseCase = getProductionByBuildingUseCase,
        _getThresholdByCategoryUseCase = getThresholdByCategoryUseCase,
        _getSettingRatioByOrganizationUseCase =
            getSettingRatioByOrganizationUseCase,
        _getSettingRatioByBuildingUseCase = getSettingRatioByBuildingUseCase,
        _getSettingRatioThresholdUseCase = getSettingRatioThresholdUseCase,
        super(ManufacturingInitial()) {
    on<TokenExpiredEvent>(_onTokenExpiredEvent);
    on<GetProductionByOrganizationEvent>(_onGetProductionByOrganizationEvent);
    on<GetProductionByBuildingEvent>(_onGetProductionByBuildingEvent);
    on<GetSettingRatioByOrganizationEvent>(
        _onGetSettingRatioByOrganizationEvent);
    on<GetSettingRatioByBuildingEvent>(_onGetSettingRatioByBuildingEvent);
  }

  final GetProductionByOrganizationUseCase _getProductionByOrganizationUseCase;
  final GetProductionByBuildingUseCase _getProductionByBuildingUseCase;
  final GetThresholdByCategoryUseCase _getThresholdByCategoryUseCase;
  final GetSettingRatioByOrganizationUseCase
      _getSettingRatioByOrganizationUseCase;
  final GetSettingRatioByBuildingUseCase _getSettingRatioByBuildingUseCase;
  final GetSettingRatioThresholdUseCase _getSettingRatioThresholdUseCase;

  final _productionByOrganizationSummaries = <ProductionByOrganizationEntity>[];
  final _thresholdSummaries = <ThresholdEntity>[];
  final _settingRatioByOrganizationSummaries =
      <SettingRatioByOrganizationEntity>[];

  DateTime? startDate;
  DateTime? endDate;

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

  DateTime? startDate;
  DateTime? endDate;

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
        print('server: ${failure}');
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

  FutureOr<void> _onTokenExpiredEvent(
    TokenExpiredEvent event,
    Emitter<ManufacturingState> emit,
  ) {
    emit(TokenExpiredState());
  }
}
