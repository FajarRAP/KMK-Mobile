import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../domain/usecases/get_setting_ratio_threshold_use_case.dart';

part 'manufacturing_event.dart';
part 'manufacturing_state.dart';

class ManufacturingBloc extends Bloc<ManufacturingEvent, ManufacturingState> {
  ManufacturingBloc({
    required GetSettingRatioByOrganizationUseCase
        getSettingRatioByOrganizationUseCase,
    required GetSettingRatioByBuildingUseCase getSettingRatioByBuildingUseCase,
    required GetSettingRatioThresholdUseCase getSettingRatioThresholdUseCase,
  })  : _getSettingRatioByOrganizationUseCase =
            getSettingRatioByOrganizationUseCase,
        _getSettingRatioByBuildingUseCase = getSettingRatioByBuildingUseCase,
        _getSettingRatioThresholdUseCase = getSettingRatioThresholdUseCase,
        super(ManufacturingInitial()) {
    on<TokenExpiredEvent>(_onTokenExpiredEvent);
    on<GetSettingRatioByOrganizationEvent>(
        _onGetSettingRatioByOrganizationEvent);
    on<GetSettingRatioByBuildingEvent>(_onGetSettingRatioByBuildingEvent);
  }

  final GetSettingRatioByOrganizationUseCase
      _getSettingRatioByOrganizationUseCase;
  final GetSettingRatioByBuildingUseCase _getSettingRatioByBuildingUseCase;
  final GetSettingRatioThresholdUseCase _getSettingRatioThresholdUseCase;

  final _settingRatioByOrganizationSummaries =
      <SettingRatioByOrganizationEntity>[];
  final _settingRatioThresholdSummaries = <ThresholdEntity>[];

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
                    _settingRatioThresholdSummaries
                      ..add(settingRatioByOrganizationThreshold),
                  ),
                ),
              );
            } else {
              _settingRatioByOrganizationSummaries
                ..clear()
                ..add(settingRatioByOrganizations);

              _settingRatioThresholdSummaries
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
