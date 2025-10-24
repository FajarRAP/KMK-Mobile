import '../../domain/entities/on_time_production_entity.dart';
import 'on_time_production_detail_model.dart';
import 'on_time_production_issue_model.dart';

class OnTimeProductionModel extends OnTimeProductionEntity {
  OnTimeProductionModel({
    required super.name,
    required super.rate,
    required super.result,
    required super.plan,
    required super.issues,
    required super.details,
  });

  factory OnTimeProductionModel.fromJson(Map<String, dynamic> json) {
    return OnTimeProductionModel(
      name: json['name'] as String? ?? '',
      rate: json['rate'] as String? ?? '',
      result: json['result'] as String? ?? '',
      plan: json['plan'] as String? ?? '',
      issues: (json['issue'] as List<dynamic>?)
              ?.map((e) => OnTimeProductionIssueModel.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          [],
      details: (json['detail'] as List<dynamic>?)
              ?.map((e) => OnTimeProductionDetailModel.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  static List<OnTimeProductionModel> fromList(List data) {
    if (data.isEmpty) return [];
    return data.map((e) => OnTimeProductionModel.fromJson(e)).toList();
  }

  factory OnTimeProductionModel.fromEntity(OnTimeProductionEntity entity) {
    return OnTimeProductionModel(
      name: entity.name,
      rate: entity.rate,
      result: entity.result,
      plan: entity.plan,
      issues: entity.issues,
      details: entity.details,
    );
  }

  OnTimeProductionEntity toEntity() {
    return OnTimeProductionEntity(
      name: name,
      rate: rate,
      result: result,
      plan: plan,
      issues: issues,
      details: details,
    );
  }
}
