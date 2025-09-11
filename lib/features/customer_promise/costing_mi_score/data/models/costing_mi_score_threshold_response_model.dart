import 'dart:convert';

import '../../domain/entities/costing_mi_score_threshold_entity.dart';
import 'costing_mi_score_threshold_model.dart';

class CostingMiScoreThresholdResponseModel {
  final String kind;
  final bool error;
  final String message;
  final int code;
  final List<CostingMiScoreThresholdModel> data;

  CostingMiScoreThresholdResponseModel({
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
      'data': data.map((x) => x.toMap()).toList(),
    };
  }

  factory CostingMiScoreThresholdResponseModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return CostingMiScoreThresholdResponseModel(
      kind: map['kind'] as String,
      error: map['error'] as bool,
      message: map['message'] as String,
      code: map['code'] as int,
      data: List<CostingMiScoreThresholdModel>.from(
        (map['data'] as List<dynamic>).map<CostingMiScoreThresholdModel>(
          (x) =>
              CostingMiScoreThresholdModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory CostingMiScoreThresholdResponseModel.fromJson(String source) =>
      CostingMiScoreThresholdResponseModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  List<CostingMiScoreThresholdEntity> toEntity() =>
      data.map((e) => e.toEntity()).toList();
}
