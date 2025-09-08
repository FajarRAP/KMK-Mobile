// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeDataModel _$EmployeeDataModelFromJson(Map<String, dynamic> json) =>
    EmployeeDataModel(
      orgId: json['orgId'] as String?,
      compType: json['compType'] as String?,
      empNo: json['empNo'] as String?,
      empName: json['empName'] as String?,
      sex: json['sex'] as String?,
      deptNm: json['deptNm'] as String?,
      deptDetail: json['deptDetail'] as String?,
      jobName: json['jobName'] as String?,
      levelName: json['levelName'] as String?,
      profilePicture: json['profilePicture'] as String?,
    );

Map<String, dynamic> _$EmployeeDataModelToJson(EmployeeDataModel instance) =>
    <String, dynamic>{
      'orgId': instance.orgId,
      'compType': instance.compType,
      'empNo': instance.empNo,
      'empName': instance.empName,
      'sex': instance.sex,
      'deptNm': instance.deptNm,
      'deptDetail': instance.deptDetail,
      'jobName': instance.jobName,
      'levelName': instance.levelName,
      'profilePicture': instance.profilePicture,
    };
