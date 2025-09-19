// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:kmk/features/customer_promise/cost_defect/domain/entities/concp_by_org/concp_by_org_detail_entity.dart';

class ConcpByOrgDetailModel {
  final String type;
  final String concp;
  final String pairs;

  ConcpByOrgDetailModel({
    required this.type,
    required this.concp,
    required this.pairs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'concp': concp,
      'pairs': pairs,
    };
  }

  factory ConcpByOrgDetailModel.fromMap(Map<String, dynamic> map) {
    return ConcpByOrgDetailModel(
      type: map['type'] as String,
      concp: map['concp'] as String,
      pairs: map['pairs'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ConcpByOrgDetailModel.fromJson(String source) =>
      ConcpByOrgDetailModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  ConcpByOrgDetailEntity toEntity() => ConcpByOrgDetailEntity(
        type: type,
        concp: concp,
        pairs: pairs,
      );
}
