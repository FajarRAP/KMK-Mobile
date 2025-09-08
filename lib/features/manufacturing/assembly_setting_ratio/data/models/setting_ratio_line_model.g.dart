// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_ratio_line_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettingRatioLineModel _$SettingRatioLineModelFromJson(
  Map<String, dynamic> json,
) => SettingRatioLineModel(
  line: json['line'] as String,
  rate: json['rate'] as String,
  result: (json['result'] as num).toDouble(),
  plan: (json['plan'] as num).toDouble(),
);

Map<String, dynamic> _$SettingRatioLineModelToJson(
  SettingRatioLineModel instance,
) => <String, dynamic>{
  'line': instance.line,
  'rate': instance.rate,
  'result': instance.result,
  'plan': instance.plan,
};
