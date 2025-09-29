import '../../domain/entities/setting_ratio_by_organization_entity.dart';

class SettingRatioByOrganizationModel extends SettingRatioByOrganizationEntity {
  SettingRatioByOrganizationModel({
    required super.organizationId,
    required super.buildings,
  });

  factory SettingRatioByOrganizationModel.from(
    String organizationId,
    List<dynamic> data,
  ) {
    final building = data.map((e) => BuildingModel.fromJson(e)).toList();

    return SettingRatioByOrganizationModel(
      organizationId: organizationId,
      buildings: building,
    );
  }
}

class BuildingModel extends BuildingEntity {
  BuildingModel({
    required super.building,
    required super.rate,
    required super.result,
    required super.plan,
  });

  factory BuildingModel.fromJson(Map<String, dynamic> json) {
    return BuildingModel(
      building: json['building'] as String? ?? '',
      rate: json['rate'] as String? ?? '',
      result: (json['result'] as int? ?? 0.0).toDouble(),
      plan: (json['plan'] as int? ?? 0.0).toDouble(),
    );
  }
}
