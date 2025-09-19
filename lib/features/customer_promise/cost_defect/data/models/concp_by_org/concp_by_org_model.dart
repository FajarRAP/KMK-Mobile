// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:kmk/features/customer_promise/cost_defect/data/models/concp_by_org/concp_by_org_detail_model.dart';
import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_by_org/concp_by_org_entity.dart';

class ConcpByOrgModel {
  final String type;
  final String rate;
  final String actual;
  final String target;
  final String copq;
  final List<ConcpByOrgDetailModel> detail;

  ConcpByOrgModel({
    required this.type,
    required this.rate,
    required this.actual,
    required this.target,
    required this.copq,
    required this.detail,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'rate': rate,
      'actual': actual,
      'target': target,
      'copq': copq,
      'detail': detail.map((x) => x.toMap()).toList(),
    };
  }

  factory ConcpByOrgModel.fromMap(Map<String, dynamic> map) {
    return ConcpByOrgModel(
      type: map['type'] as String,
      rate: map['rate'] as String,
      actual: map['actual'] as String,
      target: map['target'] as String,
      copq: map['copq'] as String,
      detail: List<ConcpByOrgDetailModel>.from(
        (map['detail'] as List<dynamic>).map<ConcpByOrgDetailModel>(
          (x) => ConcpByOrgDetailModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory ConcpByOrgModel.fromJson(String source) =>
      ConcpByOrgModel.fromMap(json.decode(source) as Map<String, dynamic>);

  ConcpByOrgEntity toEntity() => ConcpByOrgEntity(
        type: type,
        rate: rate,
        actual: actual,
        target: target,
        copq: copq,
        detail: detail.map((e) => e.toEntity()).toList(),
      );
}
