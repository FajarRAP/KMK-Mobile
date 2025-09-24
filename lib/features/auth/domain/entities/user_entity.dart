import 'user_access_entity.dart';

class UserEntity {
  const UserEntity({
    required this.organizationId,
    required this.companyType,
    required this.employeeNumber,
    required this.employeeName,
    this.sex,
    this.departmentName,
    this.departmentDetail,
    this.jobName,
    this.levelName,
    this.profilePicture,
    required this.access,
  });

  final String organizationId;
  final String companyType;
  final String employeeNumber;
  final String employeeName;
  final String? sex;
  final String? departmentName;
  final String? departmentDetail;
  final String? jobName;
  final String? levelName;
  final String? profilePicture;
  final UserAccessEntity access;
}
