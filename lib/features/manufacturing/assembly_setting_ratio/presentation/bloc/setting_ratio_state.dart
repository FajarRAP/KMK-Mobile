part of 'setting_ratio_bloc.dart';

sealed class SettingRatioState extends Equatable {
  const SettingRatioState();

  @override
  List<Object> get props => [];
}

final class SettingRatioInitial extends SettingRatioState {}

// State for load setting ratio by organization
final class SettingRatioByOrganizationLoading extends SettingRatioState {}

final class SettingRatioByOrganizationSuccess extends SettingRatioState {
  final String orgId;
  final SettingRatioByOrganizationEntity settingRatioByOrganization;

  const SettingRatioByOrganizationSuccess({
    required this.orgId,
    required this.settingRatioByOrganization,
  });

  @override
  List<Object> get props => [orgId, settingRatioByOrganization];
}

final class SettingRatioByOrganizationFailure extends SettingRatioState {
  final String errorMessage;

  const SettingRatioByOrganizationFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}

// State for load setting ratio by building
final class SettingRatioByBuildingLoading extends SettingRatioState {}

final class SettingRatioByBuildingSuccess extends SettingRatioState {
  final SettingRatioByBuildingEntity settingRatioByBuilding;

  const SettingRatioByBuildingSuccess({required this.settingRatioByBuilding});

  @override
  List<Object> get props => [settingRatioByBuilding];
}

final class SettingRatioByBuildingFailure extends SettingRatioState {
  final String errorMessage;

  const SettingRatioByBuildingFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
