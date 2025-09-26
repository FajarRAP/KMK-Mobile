part of 'setting_ratio_bloc.dart';

sealed class SettingRatioEvent extends Equatable {
  const SettingRatioEvent();

  @override
  List<Object> get props => [];
}

final class SettingRatioByOrganizationFetched extends SettingRatioEvent {
  final String startDate;
  final String endDate;
  final UserEntity userEntity;

  const SettingRatioByOrganizationFetched({
    required this.startDate,
    required this.endDate,
    required this.userEntity,
  });

  @override
  List<Object> get props => [startDate, endDate];
}

final class SettingRatioByBuildingFetched extends SettingRatioEvent {
  final String orgId;
  final String building;
  final String startDate;
  final String endDate;

  const SettingRatioByBuildingFetched({
    required this.orgId,
    required this.building,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object> get props => [orgId, building, startDate, endDate];
}
