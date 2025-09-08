import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/manufacturing/production/data/models/production_threshold_model.dart';

part 'production_threshold_response_model.g.dart';

@JsonSerializable()
class ProductionThresholdResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<ProductionThresholdModel>? data;

  ProductionThresholdResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory ProductionThresholdResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ProductionThresholdResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ProductionThresholdResponseModelToJson(this);
}
