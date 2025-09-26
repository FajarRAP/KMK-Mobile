// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../../domain/entities/fotp_by_org_entity.dart';
import 'detail_model.dart';
import 'issue_model.dart';

class FotpByOrgModel {
  FotpByOrgModel({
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
  final List<IssueModel> issue;
  final List<DetailModel> detail;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'rate': rate,
      'result': result,
      'plan': plan,
      'issue': issue.map((x) => x.toMap()).toList(),
      'detail': detail.map((x) => x.toMap()).toList(),
    };
  }

  factory FotpByOrgModel.fromMap(Map<String, dynamic> map) {
    return FotpByOrgModel(
      name: map['name'] as String,
      rate: map['rate'] as String,
      result: map['result'] as String,
      plan: map['plan'] as String,
      issue: List<IssueModel>.from(
        (map['issue'] as List<dynamic>).map<IssueModel>(
          (x) => IssueModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
      detail: List<DetailModel>.from(
        (map['detail'] as List<dynamic>).map<DetailModel>(
          (x) => DetailModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  FotpByOrgEntity toEntity() {
    return FotpByOrgEntity(
      name: name,
      rate: rate,
      result: result,
      plan: plan,
      issue: issue.map((e) => e.toEntity()).toList(),
      detail: detail.map((e) => e.toEntity()).toList(),
    );
  }
}
