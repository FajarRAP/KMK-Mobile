import '../../domain/entities/on_time_production_detail_entity.dart';

class OnTimeProductionDetailModel extends OnTimeProductionDetailEntity {
  OnTimeProductionDetailModel({
    required super.name,
    required super.result,
  });

  factory OnTimeProductionDetailModel.fromJson(Map<String, dynamic> json) {
    return OnTimeProductionDetailModel(
      name: json['name'] as String? ?? '',
      result: json['result'] as String? ?? '',
    );
  }

  OnTimeProductionDetailEntity toEntity() {
    return OnTimeProductionDetailEntity(
      name: name,
      result: result,
    );
  }
}
