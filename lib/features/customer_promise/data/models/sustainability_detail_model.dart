import 'package:hive_ce/hive.dart';

import '../../domain/entities/sustainability_detail_entity.dart';
import 'sustainability_detail_index_model.dart';

class SustainabilityDetailModel extends SustainabilityDetailEntity
    with HiveObjectMixin {
  SustainabilityDetailModel({
    required super.categoryName,
    required super.total,
    required super.format,
    required super.indices,
  });

  factory SustainabilityDetailModel.fromJson(Map<String, dynamic> json) {
    final indices = List.from(json['detail']);

    return SustainabilityDetailModel(
      categoryName: json['categoryName'],
      total: json['total'],
      format: json['format'],
      indices: indices
          .map((e) => SustainabilityDetailIndexModel.fromJson(e).toEntity())
          .toList(),
    );
  }

  factory SustainabilityDetailModel.fromEntity(
      SustainabilityDetailEntity entity) {
    return SustainabilityDetailModel(
      categoryName: entity.categoryName,
      total: entity.total,
      format: entity.format,
      indices: entity.indices
          .map((e) => SustainabilityDetailIndexModel.fromEntity(e))
          .toList(),
    );
  }

  SustainabilityDetailEntity toEntity() {
    return SustainabilityDetailEntity(
      categoryName: categoryName,
      total: total,
      format: format,
      indices: indices,
    );
  }
}
