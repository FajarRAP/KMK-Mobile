import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/bucket_entity.dart';

part 'bucket_model.g.dart';

@JsonSerializable()
class BucketModel {
  final String rate;
  final String result;
  final String target;
  final String lastResult;

  BucketModel({
    required this.rate,
    required this.result,
    required this.target,
    required this.lastResult,
  });

  factory BucketModel.fromJson(Map<String, dynamic> json) =>
      _$BucketModelFromJson(json);

  Map<String, dynamic> toJson() => _$BucketModelToJson(this);

  BucketEntity toEntity() => BucketEntity(
    rate: rate,
    result: result,
    target: target,
    lastResult: lastResult,
  );
}
