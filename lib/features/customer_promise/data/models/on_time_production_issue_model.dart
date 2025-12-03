import '../../domain/entities/on_time_production_issue_entity.dart';

class OnTimeProductionIssueModel extends OnTimeProductionIssueEntity {
  OnTimeProductionIssueModel({
    required super.no,
    required super.caseId,
    required super.rate,
    required super.pairs,
    required super.status,
    required super.issueDesc,
    required super.resolution,
  });

  factory OnTimeProductionIssueModel.fromJson(Map<String, dynamic> json) {
    return OnTimeProductionIssueModel(
      no: json['no'] as String? ?? '',
      caseId: json['caseId'] as String? ?? '',
      rate: json['rate'] as String? ?? '',
      pairs: json['pairs'] as String? ?? '',
      status: json['status'] as String? ?? '',
      issueDesc: json['issueDesc'] as String? ?? '',
      resolution: json['resolution'] as String? ?? '',
    );
  }

  OnTimeProductionIssueEntity toEntity() {
    return OnTimeProductionIssueEntity(
      no: no,
      caseId: caseId,
      rate: rate,
      pairs: pairs,
      status: status,
      issueDesc: issueDesc,
      resolution: resolution,
    );
  }
}
