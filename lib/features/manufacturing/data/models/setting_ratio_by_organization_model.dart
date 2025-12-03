import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../domain/entities/setting_ratio_by_organization_entity.dart';

class SettingRatioByOrganizationModel extends SettingRatioByOrganizationEntity
    with HiveObjectMixin {
  SettingRatioByOrganizationModel({
    required super.organizationId,
    required super.buildings,
  });

  factory SettingRatioByOrganizationModel.from(
    String organizationId,
    List<dynamic> data,
  ) {
    final building =
        data.map((e) => SettingRatioBuildingModel.fromJson(e)).toList();

    return SettingRatioByOrganizationModel(
      organizationId: organizationId,
      buildings: building,
    );
  }

  factory SettingRatioByOrganizationModel.fromEntity(
      SettingRatioByOrganizationEntity entity) {
    return SettingRatioByOrganizationModel(
      organizationId: entity.organizationId,
      buildings: entity.buildings
          .map((e) => SettingRatioBuildingModel.fromEntity(e))
          .toList(),
    );
  }

  SettingRatioByOrganizationEntity toEntity() {
    return SettingRatioByOrganizationEntity(
      organizationId: organizationId,
      buildings: buildings,
    );
  }
}

class SettingRatioBuildingModel extends BuildingEntity with HiveObjectMixin {
  SettingRatioBuildingModel({
    required super.building,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory SettingRatioBuildingModel.fromJson(Map<String, dynamic> json) {
    return SettingRatioBuildingModel(
      building: json['building'] as String? ?? '',
      rate: json['rate'] as String? ?? '',
      result: (json['result'] as num? ?? 0.0).toDouble(),
      plan: (json['plan'] as int? ?? 0.0).toDouble(),
    );
  }

  factory SettingRatioBuildingModel.fromEntity(BuildingEntity entity) {
    return SettingRatioBuildingModel(
      building: entity.building,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
    );
  }
}
