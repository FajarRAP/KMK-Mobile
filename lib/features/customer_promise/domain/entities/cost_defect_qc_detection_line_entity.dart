import 'package:equatable/equatable.dart';

class CostDefectQcDetectionLineEntity extends Equatable {
  const CostDefectQcDetectionLineEntity({
    required this.line,
    required this.aGrade,
    required this.rework,
    required this.achievement,
  });

  final String line;
  final String aGrade;
  final String rework;
  final String achievement;

  @override
  List<Object?> get props => [line, aGrade, rework, achievement];
}
