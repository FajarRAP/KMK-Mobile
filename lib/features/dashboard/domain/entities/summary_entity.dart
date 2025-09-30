import 'package:equatable/equatable.dart';

class SummaryEntity extends Equatable {
  const SummaryEntity({
    required this.name,
    required this.rate,
    required this.result,
    required this.target,
    required this.lastResult,
  });

  final String name;
  final String rate;
  final String result;
  final String target;
  final String lastResult;

  @override
  List<Object?> get props => [name, rate, result, target, lastResult];
}
