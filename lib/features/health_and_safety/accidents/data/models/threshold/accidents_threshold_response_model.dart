import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/health_and_safety/accidents/data/models/threshold/accidents_threshold_data_model.dart';

part 'accidents_threshold_response_model.g.dart';

@JsonSerializable()
class AccidentsThresholdResponseModel {
  @JsonKey(name: "kind")
  final String? kind;
  @JsonKey(name: "error")
  final bool? error;
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "code")
  final int? code;
  @JsonKey(name: "data")
  final List<AccidentsThresholdDataModel>? data;

  AccidentsThresholdResponseModel({
    this.kind,
    this.error,
    this.message,
    this.code,
    this.data,
  });

  factory AccidentsThresholdResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccidentsThresholdResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AccidentsThresholdResponseModelToJson(this);
}
