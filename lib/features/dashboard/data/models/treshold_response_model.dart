import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/dashboard/data/models/treshold_model.dart';

part 'treshold_response_model.g.dart';

@JsonSerializable()
class TresholdResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<TresholdModel>? data;

  TresholdResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory TresholdResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TresholdResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TresholdResponseModelToJson(this);
}
