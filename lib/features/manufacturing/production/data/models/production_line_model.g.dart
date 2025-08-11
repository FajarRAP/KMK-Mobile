// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_line_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductionLineModel _$ProductionLineModelFromJson(Map<String, dynamic> json) =>
    ProductionLineModel(
      line: json['line'] as String,
      rate: json['rate'] as String,
      result: (json['result'] as num).toDouble(),
      plan: (json['plan'] as num).toDouble(),
    );

Map<String, dynamic> _$ProductionLineModelToJson(
  ProductionLineModel instance,
) => <String, dynamic>{
  'line': instance.line,
  'rate': instance.rate,
  'result': instance.result,
  'plan': instance.plan,
};
