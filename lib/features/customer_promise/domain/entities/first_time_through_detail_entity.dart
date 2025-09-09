import 'package:equatable/equatable.dart';

class FirstTimeThroughDetailEntity extends Equatable {
  const FirstTimeThroughDetailEntity({
    required this.name,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String name;
  final String rate;
  final num result;
  final num plan;

  @override
  List<Object?> get props => [name, rate, result, plan];
}
