import 'package:equatable/equatable.dart';

class CostingMiScoreEntity extends Equatable {
  const CostingMiScoreEntity({
    required this.month,
    required this.indexName,
    required this.weight,
    required this.score,
    required this.finalScore,
  });

  final String month;
  final String indexName;
  final String weight;
  final String score;
  final String finalScore;

  @override
  List<Object?> get props => [month, indexName, weight, score, finalScore];
}
