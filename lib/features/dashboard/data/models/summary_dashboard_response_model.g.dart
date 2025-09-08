// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary_dashboard_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SummaryDashboardResponseModel _$SummaryDashboardResponseModelFromJson(
  Map<String, dynamic> json,
) => SummaryDashboardResponseModel(
  kind: json['kind'] as String,
  error: json['error'] as bool,
  message: json['message'] as String?,
  code: (json['code'] as num).toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => SummaryDashboardModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SummaryDashboardResponseModelToJson(
  SummaryDashboardResponseModel instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'error': instance.error,
  'message': instance.message,
  'code': instance.code,
  'data': instance.data,
};
