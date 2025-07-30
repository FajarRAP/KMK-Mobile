import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/employee_data_entity.dart';

part 'employee_data_model.g.dart';

@JsonSerializable()
class EmployeeDataModel extends HiveObject {
  final String? orgId;
  final String? compType;
  final String? empNo;
  final String? empName;
  final String? sex;
  final String? deptNm;
  final String? deptDetail;
  final String? jobName;
  final String? levelName;
  final String? profilePicture;

  EmployeeDataModel({
    required this.orgId,
    required this.compType,
    required this.empNo,
    required this.empName,
    required this.sex,
    required this.deptNm,
    required this.deptDetail,
    required this.jobName,
    required this.levelName,
    required this.profilePicture,
  });

  factory EmployeeDataModel.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeDataModelToJson(this);

  EmployeeDataEntity toEntity() {
    return EmployeeDataEntity(
      orgId: orgId,
      compType: compType,
      empNo: empNo,
      empName: empName,
      sex: sex,
      deptNm: deptNm,
      deptDetail: deptDetail,
      jobName: jobName,
      levelName: levelName,
      profilePicture: profilePicture,
    );
  }
}
