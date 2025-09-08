// ignore_for_file: public_member_api_docs, sort_constructors_first
class CostingMiScoreEntity {
  final String month;
  final String indexName;
  final String weight;
  final String score;
  final String finalScore;
  final String? color;

  CostingMiScoreEntity({
    required this.month,
    required this.indexName,
    required this.weight,
    required this.score,
    required this.finalScore,
    this.color,
  });

  CostingMiScoreEntity copyWith({
    String? month,
    String? indexName,
    String? weight,
    String? score,
    String? finalScore,
    String? color,
  }) {
    return CostingMiScoreEntity(
      month: month ?? this.month,
      indexName: indexName ?? this.indexName,
      weight: weight ?? this.weight,
      score: score ?? this.score,
      finalScore: finalScore ?? this.finalScore,
      color: color ?? this.color,
    );
  }
}
