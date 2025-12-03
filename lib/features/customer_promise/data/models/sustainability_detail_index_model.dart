import 'package:hive_ce/hive.dart';

import '../../domain/entities/sustainability_detail_index_entity.dart';

class SustainabilityDetailIndexModel extends SustainabilityDetailIndexEntity
    with HiveObjectMixin {
  SustainabilityDetailIndexModel({
    required super.indexName,
    required super.target,
    required super.result,
    required super.achievement,
  });

  factory SustainabilityDetailIndexModel.fromJson(Map<String, dynamic> json) {
    return SustainabilityDetailIndexModel(
      indexName: json['indexName'],
      target: json['target'],
      result: json['result'],
      achievement: json['achievement'],
    );
  }

  factory SustainabilityDetailIndexModel.fromEntity(
      SustainabilityDetailIndexEntity entity) {
    return SustainabilityDetailIndexModel(
      indexName: entity.indexName,
      target: entity.target,
      result: entity.result,
      achievement: entity.achievement,
    );
  }

  SustainabilityDetailIndexEntity toEntity() {
    return SustainabilityDetailIndexEntity(
      indexName: indexName,
      target: target,
      result: result,
      achievement: achievement,
    );
  }
}
