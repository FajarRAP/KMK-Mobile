import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/target_entity.dart';

part 'target_model.g.dart';

@JsonSerializable()
class TargetModel {
  final String rate;
  final String result;
  final String target;
  final String lastResult;

  TargetModel({
    required this.rate,
    required this.result,
    required this.target,
    required this.lastResult,
  });

  factory TargetModel.fromJson(Map<String, dynamic> json) =>
      _$TargetModelFromJson(json);

  Map<String, dynamic> toJson() => _$TargetModelToJson(this);

  TargetEntity toEntity() => TargetEntity(
    rate: rate,
    result: result,
    target: target,
    lastResult: lastResult,
  );
}
