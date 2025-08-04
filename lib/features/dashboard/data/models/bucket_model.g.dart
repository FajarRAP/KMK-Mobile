// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bucket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BucketModel _$BucketModelFromJson(Map<String, dynamic> json) => BucketModel(
  rate: json['rate'] as String,
  result: json['result'] as String,
  target: json['target'] as String,
  lastResult: json['lastResult'] as String,
);

Map<String, dynamic> _$BucketModelToJson(BucketModel instance) =>
    <String, dynamic>{
      'rate': instance.rate,
      'result': instance.result,
      'target': instance.target,
      'lastResult': instance.lastResult,
    };
