import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/health_and_safety/accidents/domain/entities/accidents_threshold_entity.dart';

part 'accidents_threshold_data_model.g.dart';

@JsonSerializable()
class AccidentsThresholdDataModel {
  @JsonKey(name: "orgId")
  final String? orgId;
  @JsonKey(name: "periodMonth")
  final String? periodMonth;
  @JsonKey(name: "category")
  final String? category;
  @JsonKey(name: "thresholdName")
  final String? thresholdName;
  @JsonKey(name: "thresholdType")
  final String? thresholdType;
  @JsonKey(name: "min")
  final int? min;
  @JsonKey(name: "mid")
  final int? mid;
  @JsonKey(name: "max")
  final int? max;

  AccidentsThresholdDataModel({
    this.orgId,
    this.periodMonth,
    this.category,
    this.thresholdName,
    this.thresholdType,
    this.min,
    this.mid,
    this.max,
  });

  factory AccidentsThresholdDataModel.fromJson(Map<String, dynamic> json) =>
      _$AccidentsThresholdDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccidentsThresholdDataModelToJson(this);

  AccidentsThresholdEntity toEntity() => AccidentsThresholdEntity(
    orgId: orgId ?? '',
    periodMonth: periodMonth ?? '',
    category: category ?? '',
    thresholdName: thresholdName ?? '',
    thresholdType: thresholdType ?? '',
    min: min ?? 0,
    mid: mid ?? 0,
    max: max ?? 0,
  );
}
