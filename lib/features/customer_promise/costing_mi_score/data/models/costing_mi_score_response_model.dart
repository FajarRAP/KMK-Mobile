// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:kmk/features/customer_promise/costing_mi_score/data/models/costing_mi_score_model.dart';
import 'package:kmk/features/customer_promise/costing_mi_score/domain/entities/costing_mi_score_entity.dart';

class CostingMiScoreResponseModel {
  final String kind;
  final bool error;
  final String message;
  final int code;
  final List<dynamic>? data;

  CostingMiScoreResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'error': error,
      'message': message,
      'code': code,
      'data': data,
    };
  }

  factory CostingMiScoreResponseModel.fromMap(Map<String, dynamic> map) {
    return CostingMiScoreResponseModel(
      kind: map['kind'] as String,
      error: map['error'] as bool,
      message: map['message'] as String,
      code: map['code'] as int,
      data: map['data'] != null
          ? List<dynamic>.from((map['data'] as List<dynamic>))
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory CostingMiScoreResponseModel.fromJson(String source) =>
      CostingMiScoreResponseModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  static List<CostingMiScoreEntity> fromJsonList(List data) {
    if (data.isEmpty) return [];
    return data.map((e) => CostingMiScoreModel.fromMap(e).toEntity()).toList();
  }
}
