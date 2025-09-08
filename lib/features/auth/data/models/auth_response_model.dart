import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/auth/data/models/access_credentials_model.dart';

part 'auth_response_model.g.dart';

@JsonSerializable()
class AuthResponseModel {
  final String kind;
  final bool error;
  final String? message;
  final int code;
  final List<AccessCredentialsModel>? data;

  AuthResponseModel({
    required this.kind,
    required this.error,
    required this.message,
    required this.code,
    required this.data,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);
}
