import '../../domain/entities/costing_mi_score_entity.dart';

class CostingMiScoreModel extends CostingMiScoreEntity {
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

  static List<CostingMiScoreModel> fromList(List data) {
    if (data.isEmpty) return [];
    return data.map((e) => CostingMiScoreModel.fromJson(e)).toList();
  }
}
