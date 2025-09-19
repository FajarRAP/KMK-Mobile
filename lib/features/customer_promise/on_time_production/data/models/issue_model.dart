// ignore_for_file: public_member_api_docs, sort_constructors_first

import '../../domain/entities/issue_entity.dart';

class IssueModel {
  IssueModel({
    required this.no,
    required this.caseId,
    required this.rate,
    required this.pairs,
    required this.status,
    required this.issueDesc,
    required this.resolution,
  });

  final String no;
  final String caseId;
  final String rate;
  final String pairs;
  final String status;
  final String issueDesc;
  final String resolution;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'no': no,
      'caseid': caseId,
      'rate': rate,
      'pairs': pairs,
      'status': status,
      'issueDesc': issueDesc,
      'resolution': resolution,
    };
  }

  factory IssueModel.fromMap(Map<String, dynamic> map) {
    return IssueModel(
      no: map['no'] as String,
      caseId: map['caseid'] as String,
      rate: map['rate'] as String,
      pairs: map['pairs'] as String,
      status: map['status'] as String,
      issueDesc: map['issueDesc'] as String,
      resolution: map['resolution'] as String,
    );
  }

  IssueEntity toEntity() {
    return IssueEntity(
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
