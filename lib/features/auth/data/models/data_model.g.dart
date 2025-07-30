// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DataModel _$DataModelFromJson(Map<String, dynamic> json) => DataModel(
  accessToken: json['accessToken'] as String,
  tokenType: json['tokenType'] as String,
  employeeData: EmployeeDataModel.fromJson(
    json['employeeData'] as Map<String, dynamic>,
  ),
  accessList: AccessCredentialsModel.fromJson(
    json['accessList'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$DataModelToJson(DataModel instance) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'tokenType': instance.tokenType,
  'employeeData': instance.employeeData,
  'accessList': instance.accessList,
};
