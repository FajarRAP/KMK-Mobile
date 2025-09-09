import 'package:equatable/equatable.dart';

import 'first_time_through_detail_entity.dart';

class FirstTimeThroughEntity extends Equatable {
  const FirstTimeThroughEntity({
    required this.rate,
    required this.result,
    required this.plan,
    required this.details,
  });

  final String rate;
  final num result;
  final num plan;
  final List<FirstTimeThroughDetailEntity> details;

  @override
  List<Object?> get props => [rate, result, plan, details];
}
