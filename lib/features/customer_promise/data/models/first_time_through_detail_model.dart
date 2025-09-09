import '../../domain/entities/first_time_through_detail_entity.dart';

class FirstTimeThroughDetailModel extends FirstTimeThroughDetailEntity {
  const FirstTimeThroughDetailModel({
    required super.name,
    required super.rate,
    required super.result,
    required super.plan,
  });

  FirstTimeThroughDetailEntity toEntity() {
    return FirstTimeThroughDetailEntity(
      name: name,
      rate: rate,
      result: result,
      plan: plan,
    );
  }

  factory FirstTimeThroughDetailModel.fromJson(Map<String, dynamic> json) {
    return FirstTimeThroughDetailModel(
      name: json['name'],
      rate: json['rate'],
      result: json['result'],
      plan: json['plan'],
    );
  }
}
