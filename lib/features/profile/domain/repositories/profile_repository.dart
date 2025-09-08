import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/employee_data_entity.dart';

abstract class ProfileRepository {
  Either<Failure, EmployeeDataEntity> getUserProfile();
}
