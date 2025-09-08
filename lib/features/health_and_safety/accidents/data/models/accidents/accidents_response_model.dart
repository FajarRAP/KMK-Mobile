import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/health_and_safety/accidents/data/models/accidents/accidents_data_model.dart';

part 'accidents_response_model.g.dart';

@JsonSerializable()
class AccidentsResponseModel {
  @JsonKey(name: "kind")
  final String? kind;
  @JsonKey(name: "error")
  final bool? error;
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "code")
  final int? code;
  @JsonKey(name: "data")
  final List<AccidentsDataModel>? data;

  AccidentsResponseModel({
    this.kind,
    this.error,
    this.message,
    this.code,
    this.data,
  });

  factory AccidentsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccidentsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccidentsResponseModelToJson(this);
}
