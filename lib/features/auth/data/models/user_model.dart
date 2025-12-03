import '../../domain/entities/user_entity.dart';
import 'user_access_model.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.organizationId,
    required super.companyType,
    required super.employeeNumber,
    required super.employeeName,
    super.sex,
    super.departmentName,
    super.departmentDetail,
    super.jobName,
    super.levelName,
    super.profilePicture,
    required super.access,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final user = json['employeeData'];

    return UserModel(
      organizationId: user['orgId'],
      companyType: user['compType'],
      employeeNumber: user['empNo'],
      employeeName: user['empName'],
      access: UserAccessModel.fromJson(json['accessList']),
      departmentDetail: user['deptDetail'],
      departmentName: user['deptNm'],
      jobName: user['jobName'],
      levelName: user['levelName'],
      profilePicture: user['profilePicture'],
      sex: user['sex'],
    );
  }

  factory UserModel.fromLocalJson(Map<String, dynamic> json) {
    return UserModel(
      organizationId: json['orgId'],
      companyType: json['compType'],
      employeeNumber: json['empNo'],
      employeeName: json['empName'],
      departmentDetail: json['deptDetail'],
      departmentName: json['deptNm'],
      jobName: json['jobName'],
      levelName: json['levelName'],
      profilePicture: json['profilePicture'],
      sex: json['sex'],
      access: UserAccessModel.fromJson(json['access']),
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      organizationId: entity.organizationId,
      companyType: entity.companyType,
      employeeNumber: entity.employeeNumber,
      employeeName: entity.employeeName,
      sex: entity.sex,
      departmentName: entity.departmentName,
      departmentDetail: entity.departmentDetail,
      jobName: entity.jobName,
      levelName: entity.levelName,
      profilePicture: entity.profilePicture,
      access: UserAccessModel.fromEntity(entity.access),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'orgId': organizationId,
      'compType': companyType,
      'empNo': employeeNumber,
      'empName': employeeName,
      'sex': sex,
      'deptNm': departmentName,
      'deptDetail': departmentDetail,
      'jobName': jobName,
      'levelName': levelName,
      'profilePicture': profilePicture,
      'access': UserAccessModel.fromEntity(access).toJson(),
    };
  }

  UserEntity toEntity() {
    return UserEntity(
      organizationId: organizationId,
      companyType: companyType,
      employeeNumber: employeeNumber,
      employeeName: employeeName,
      sex: sex,
      departmentName: departmentName,
      departmentDetail: departmentDetail,
      jobName: jobName,
      levelName: levelName,
      profilePicture: profilePicture,
      access: access,
    );
  }
}
