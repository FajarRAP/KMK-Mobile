import 'package:hive_ce/hive.dart';

import '../../domain/entities/costing_mi_score_entity.dart';

class CostingMiScoreModel extends CostingMiScoreEntity with HiveObjectMixin {
  CostingMiScoreModel({
    required super.month,
    required super.indexName,
    required super.weight,
    required super.score,
    required super.finalScore,
  });

  factory CostingMiScoreModel.fromJson(Map<String, dynamic> json) {
    return CostingMiScoreModel(
      month: json['month'] as String? ?? '',
      indexName: json['indexName'] as String? ?? '',
      weight: json['weight'] as String? ?? '',
      score: json['score'] as String? ?? '',
      finalScore: json['finalScore'] as String? ?? '',
    );
  }

  factory CostingMiScoreModel.fromEntity(CostingMiScoreEntity entity) {
    return CostingMiScoreModel(
      month: entity.month,
      indexName: entity.indexName,
      weight: entity.weight,
      score: entity.score,
      finalScore: entity.finalScore,
    );
  }

  static List<CostingMiScoreModel> fromList(List data) {
    if (data.isEmpty) return [];
    return data.map((e) => CostingMiScoreModel.fromJson(e)).toList();
  }

  CostingMiScoreEntity toEntity() {
    return CostingMiScoreEntity(
      month: month,
      indexName: indexName,
      weight: weight,
      score: score,
      finalScore: finalScore,
    );
  }
}
