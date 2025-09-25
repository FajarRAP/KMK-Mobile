import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/params/params.dart';
import '../../../../auth/domain/entities/user_entity.dart';
import '../../../../auth/domain/usecases/get_access_token_use_case.dart';
// import '../../../../auth/domain/usecases/get_user_org_id.dart';
import '../../domain/entities/setting_ratio_by_building_entity.dart';
import '../../domain/entities/setting_ratio_by_organization_entity.dart';
import '../../domain/usecases/get_setting_ratio_by_building_usecase.dart';
import '../../domain/usecases/get_setting_ratio_by_organization_usecase.dart';

part 'setting_ratio_event.dart';
part 'setting_ratio_state.dart';

class SettingRatioBloc extends Bloc<SettingRatioEvent, SettingRatioState> {
  final GetSettingRatioByOrganizationUseCase
      getSettingRatioByOrganizationUseCase;
  final GetSettingRatioByBuildingUseCase getSettingRatioByBuildingUseCase;
  final GetAccessTokenUseCase getAccessTokenUseCase;
  // final GetUserOrgId getUserOrgId;

  SettingRatioBloc({
    required this.getSettingRatioByOrganizationUseCase,
    required this.getSettingRatioByBuildingUseCase,
    required this.getAccessTokenUseCase,
    // required this.getUserOrgId,
  }) : super(SettingRatioInitial()) {
    on<SettingRatioByOrganizationFetched>(_onSettingRatioByOrganizationFetched);
    on<SettingRatioByBuildingFetched>(_onSettingRatioByBuildingFetched);
  }

  Future<void> _onSettingRatioByOrganizationFetched(
    SettingRatioByOrganizationFetched event,
    Emitter<SettingRatioState> emit,
  ) async {
    String? accessToken;
    emit(SettingRatioByOrganizationLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());

    accessTokenResult.fold(
      (failure) => emit(
          SettingRatioByOrganizationFailure(errorMessage: failure.message)),
      (token) => accessToken = token,
    );
    // final orgId = getUserOrgId.call();

    final result = await getSettingRatioByOrganizationUseCase.call(
      accessToken!,
      event.user.organizationId,
      event.startDate,
      event.endDate,
    );

    result.fold(
      (failure) => emit(
        SettingRatioByOrganizationFailure(errorMessage: failure.message),
      ),
      (settingRatioByOrganization) => emit(
        SettingRatioByOrganizationSuccess(
          orgId: event.user.organizationId,
          settingRatioByOrganization: settingRatioByOrganization,
        ),
      ),
    );
  }

  Future<void> _onSettingRatioByBuildingFetched(
    SettingRatioByBuildingFetched event,
    Emitter<SettingRatioState> emit,
  ) async {
    String? accessToken;
    emit(SettingRatioByBuildingLoading());

    final accessTokenResult = await getAccessTokenUseCase.call(NoParams());
    accessTokenResult.fold(
      (failure) =>
          emit(SettingRatioByBuildingFailure(errorMessage: failure.message)),
      (token) => accessToken = token,
    );

    final result = await getSettingRatioByBuildingUseCase.call(
      accessToken!,
      event.orgId,
      event.startDate,
      event.endDate,
      event.building,
    );

    result.fold(
      (failure) =>
          emit(SettingRatioByBuildingFailure(errorMessage: failure.message)),
      (settingRatioByBuilding) => emit(
        SettingRatioByBuildingSuccess(
          settingRatioByBuilding: settingRatioByBuilding,
        ),
      ),
    );
  }
}
