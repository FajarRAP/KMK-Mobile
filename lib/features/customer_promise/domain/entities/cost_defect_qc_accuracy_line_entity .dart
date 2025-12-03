import 'package:equatable/equatable.dart';

class CostDefectQcAccuracyLineEntity extends Equatable {
  const CostDefectQcAccuracyLineEntity({
    required this.line,
    required this.accuracy,
    required this.target,
    required this.achievement,
  });

  final String line;
  final String accuracy;
  final String target;
  final String achievement;

  @override
  List<Object?> get props => [line, accuracy, target, achievement];
}
