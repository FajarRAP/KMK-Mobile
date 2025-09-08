// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:kmk/features/customer_promise/costing_mi_score/domain/entities/costing_mi_score_entity.dart';

class CostingMiScoreModel {
  final String month;
  final String indexName;
  final String weight;
  final String score;
  final String finalScore;

  CostingMiScoreModel({
    required this.month,
    required this.indexName,
    required this.weight,
    required this.score,
    required this.finalScore,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'month': month,
      'indexName': indexName,
      'weight': weight,
      'score': score,
      'finalScore': finalScore,
    };
  }

  factory CostingMiScoreModel.fromMap(Map<String, dynamic> map) {
    return CostingMiScoreModel(
      month: map['month'] as String,
      indexName: map['indexName'] as String,
      weight: map['weight'] as String,
      score: map['score'] as String,
      finalScore: map['finalScore'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CostingMiScoreModel.fromJson(String source) =>
      CostingMiScoreModel.fromMap(json.decode(source) as Map<String, dynamic>);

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
