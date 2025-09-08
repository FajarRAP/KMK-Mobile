import 'package:json_annotation/json_annotation.dart';

import 'access_credentials_model.dart';
import 'employee_data_model.dart';

part 'data_model.g.dart';

@JsonSerializable()
class DataModel {
  final String accessToken;
  final String tokenType;
  final EmployeeDataModel employeeData;
  final AccessCredentialsModel accessList;

  DataModel({
    required this.accessToken,
    required this.tokenType,
    required this.employeeData,
    required this.accessList,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DataModelToJson(this);
}
