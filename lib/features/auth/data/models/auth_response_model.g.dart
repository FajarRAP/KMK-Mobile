// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponseModel _$AuthResponseModelFromJson(Map<String, dynamic> json) =>
    AuthResponseModel(
      kind: json['kind'] as String,
      error: json['error'] as bool,
      message: json['message'] as String?,
      code: (json['code'] as num).toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map(
            (e) => AccessCredentialsModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$AuthResponseModelToJson(AuthResponseModel instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'error': instance.error,
      'message': instance.message,
      'code': instance.code,
      'data': instance.data,
    };
