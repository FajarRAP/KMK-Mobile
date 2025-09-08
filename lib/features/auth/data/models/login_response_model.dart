import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/auth/data/models/data_model.dart';

part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  @FlexibleDataConverter()
  final dynamic data;

  LoginResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseModelToJson(this);
}

class FlexibleDataConverter implements JsonConverter<dynamic, dynamic> {
  const FlexibleDataConverter();

  @override
  dynamic fromJson(dynamic json) {
    if (json is Map<String, dynamic>) {
      return DataModel.fromJson(json);
    } else if (json is String) {
      return json;
    } else {
      return null;
    }
  }

  @override
  dynamic toJson(dynamic object) {
    if (object is DataModel) {
      return object.toJson();
    } else if (object is String) {
      return object;
    } else {
      return null;
    }
  }
}
