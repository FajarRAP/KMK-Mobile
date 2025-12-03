import 'package:hive_ce/hive.dart';

import '../../../domain/entities/accidents_by_organization/accidents_detail_entity.dart';

class AccidentsDetailModel extends AccidentsDetailEntity with HiveObjectMixin {
  AccidentsDetailModel({
    required super.location,
    required super.medium,
    required super.serious,
    required super.fatality,
  });

  factory AccidentsDetailModel.fromJson(Map<String, dynamic> json) {
    return AccidentsDetailModel(
      location: json['location'] as String? ?? '',
      medium: json['medium'] as int? ?? 0,
      serious: json['serious'] as int? ?? 0,
      fatality: json['fatality'] as int? ?? 0,
    );
  }

  factory AccidentsDetailModel.fromEntity(AccidentsDetailEntity entity) {
    return AccidentsDetailModel(
      location: entity.location,
      medium: entity.medium,
      serious: entity.serious,
      fatality: entity.fatality,
    );
  }

  AccidentsDetailEntity toEntity() {
    return AccidentsDetailEntity(
      location: location,
      medium: medium,
      serious: serious,
      fatality: fatality,
    );
  }
}
