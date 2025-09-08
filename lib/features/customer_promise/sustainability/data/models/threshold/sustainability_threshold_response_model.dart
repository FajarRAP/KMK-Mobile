// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:kmk/features/customer_promise/sustainability/data/models/threshold/threshold_model.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';

class SustainabilityThresholdResponseModel {
  final String kind;
  final bool error;
  final String message;
  final int code;
  final List<ThresholdModel> data;

  SustainabilityThresholdResponseModel({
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

  factory SustainabilityThresholdResponseModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return SustainabilityThresholdResponseModel(
      kind: map['kind'] as String,
      error: map['error'] as bool,
      message: map['message'] as String,
      code: map['code'] as int,
      data: List<ThresholdModel>.from(
        (map['data'] as List<dynamic>).map<ThresholdModel>(
          (x) => ThresholdModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory SustainabilityThresholdResponseModel.fromJson(String source) =>
      SustainabilityThresholdResponseModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  List<ThresholdEntity> toEntity() => data.map((e) => e.toEntity()).toList();
}
