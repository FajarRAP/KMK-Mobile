// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    LoginResponseModel(
      kind: json['kind'] as String,
      error: json['error'] as bool,
      message: json['message'] as String?,
      code: (json['code'] as num).toInt(),
      data: const FlexibleDataConverter().fromJson(json['data']),
    );

Map<String, dynamic> _$LoginResponseModelToJson(LoginResponseModel instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'error': instance.error,
      'message': instance.message,
      'code': instance.code,
      'data': const FlexibleDataConverter().toJson(instance.data),
    };
