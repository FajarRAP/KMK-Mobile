import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/features/auth/data/models/employee_data_model.dart';

abstract class ProfileLocalDatasource {
  EmployeeDataModel? getUserData();
}

class ProfileLocalDatasourceImpl extends ProfileLocalDatasource {
  final HiveInterface hive;

  ProfileLocalDatasourceImpl({required this.hive});

  @override
  EmployeeDataModel? getUserData() {
    final employeeBox = hive.box(HiveBox.employeeBox);
    return employeeBox.get(HiveBox.getEmployeeDataKey);
  }
}
