import 'package:equatable/equatable.dart';

class SustainabilityDetailIndexEntity extends Equatable {
  const SustainabilityDetailIndexEntity({
    required this.indexName,
    required this.target,
    required this.result,
    required this.achievement,
  });

  final String indexName;
  final String target;
  final String result;
  final String achievement;

  @override
  List<Object?> get props => [indexName, target, result, achievement];
}
