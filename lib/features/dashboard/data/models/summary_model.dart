import 'package:hive_ce/hive.dart';

import '../../domain/entities/summary_entity.dart';

class SummaryModel extends SummaryEntity with HiveObjectMixin {
  SummaryModel({
    required super.name,
    required super.rate,
    required super.result,
    required super.target,
    required super.lastResult,
  });

  factory SummaryModel.fromJson(String name, Map<String, dynamic> json) {
    return SummaryModel(
      name: name,
      rate: json['rate'],
      result: _parseToString(json['result']),
      target: json['target'],
      lastResult: json['lastResult'],
    );
  }

  factory SummaryModel.fromEntity(SummaryEntity entity) {
    return SummaryModel(
      name: entity.name,
      rate: entity.rate,
      result: entity.result,
      target: entity.target,
      lastResult: entity.lastResult,
    );
  }

  SummaryEntity toEntity() {
    return SummaryEntity(
      name: name,
      rate: rate,
      result: result,
      target: target,
      lastResult: lastResult,
    );
  }

  static String _parseToString(dynamic value) {
    if (value == null) return '';
    if (value is num) return value.toString();
    if (value is String) return value;
    return value.toString();
  }
}
