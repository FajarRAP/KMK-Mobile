import 'detail_entity.dart';
import 'issue_entity.dart';

class FotpByOrgEntity {
  FotpByOrgEntity({
    required this.name,
    required this.rate,
    required this.result,
    required this.plan,
    required this.issue,
    required this.detail,
  });

  final String name;
  final String rate;
  final String result;
  final String plan;
  final List<IssueEntity> issue;
  final List<DetailEntity> detail;
}
