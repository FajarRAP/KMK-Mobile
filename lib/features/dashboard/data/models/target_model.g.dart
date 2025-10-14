// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'target_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TargetModel _$TargetModelFromJson(Map<String, dynamic> json) => TargetModel(
      rate: json['rate'] as String,
      result: json['result'] as String,
      target: json['target'] as String,
      lastResult: json['lastResult'] as String,
    );

Map<String, dynamic> _$TargetModelToJson(TargetModel instance) =>
    <String, dynamic>{
      'rate': instance.rate,
      'result': instance.result,
      'target': instance.target,
      'lastResult': instance.lastResult,
    };
