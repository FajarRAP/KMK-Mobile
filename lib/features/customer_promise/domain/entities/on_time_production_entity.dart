import 'on_time_production_detail_entity.dart';
import 'on_time_production_issue_entity.dart';

class OnTimeProductionEntity {
  OnTimeProductionEntity({
    required this.name,
    required this.rate,
    required this.result,
    required this.plan,
    required this.issues,
    required this.details,
  });

  factory OnTimeProductionEntity.empty() {
    return OnTimeProductionEntity(
      name: '',
      rate: '',
      result: '',
      plan: '',
      issues: [],
      details: [],
    );
  }

  final String name;
  final String rate;
  final String result;
  final String plan;
  final List<OnTimeProductionIssueEntity> issues;
  final List<OnTimeProductionDetailEntity> details;
}
