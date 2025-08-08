import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/dashboard/domain/entities/treshold_entity.dart';

part 'treshold_model.g.dart';

@JsonSerializable()
class TresholdModel {
  final String orgId;
  final String periodMonth;
  final String category;
  final String thresholdName;
  final String thresholdType;
  final int min;
  final int mid;
  final int max;

  TresholdModel({
    required this.orgId,
    required this.periodMonth,
    required this.category,
    required this.thresholdName,
    required this.thresholdType,
    required this.min,
    required this.mid,
    required this.max,
  });

  factory TresholdModel.fromJson(Map<String, dynamic> json) =>
      _$TresholdModelFromJson(json);

  Map<String, dynamic> toJson() => _$TresholdModelToJson(this);

  TresholdEntity toEntity() => TresholdEntity(
    orgId: orgId,
    periodMonth: periodMonth,
    category: category,
    thresholdName: thresholdName,
    thresholdType: thresholdType,
    min: min,
    mid: mid,
    max: max,
  );
}
