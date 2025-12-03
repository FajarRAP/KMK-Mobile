import 'package:equatable/equatable.dart';

class CostDefectDetailsLineEntity extends Equatable {
  const CostDefectDetailsLineEntity({
    required this.line,
    required this.copq,
    required this.concp,
    required this.achievement,
  });

  final String line;
  final String copq;
  final String concp;
  final String achievement;

  @override
  List<Object?> get props => [line, copq, concp, achievement];
}
