import 'first_time_through_detail_model.dart';
import '../../domain/entities/first_time_through_entity.dart';

class FirstTimeThroughModel extends FirstTimeThroughEntity {
  const FirstTimeThroughModel({
    required super.rate,
    required super.result,
    required super.plan,
    required super.details,
  });

  FirstTimeThroughEntity toEntity() {
    return FirstTimeThroughEntity(
      rate: rate,
      result: result,
      plan: plan,
      details: details,
    );
  }

  factory FirstTimeThroughModel.fromJson(Map<String, dynamic> json) {
    final details = List<Map<String, dynamic>>.from(json['detail']);

    return FirstTimeThroughModel(
      rate: json['rate'],
      result: json['result'],
      plan: json['plan'],
      details: details.map(FirstTimeThroughDetailModel.fromJson).toList(),
    );
  }
}
