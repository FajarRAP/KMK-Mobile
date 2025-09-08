import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/employee_data_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_local_datasource.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileLocalDatasource profileLocalDatasource;

  ProfileRepositoryImpl({required this.profileLocalDatasource});

  @override
  Either<Failure, EmployeeDataEntity> getUserProfile() {
    final result = profileLocalDatasource.getUserData();

    if (result != null) {
      return Right(result.toEntity());
    } else {
      return const Left(Failure(message: 'Data user null'));
    }
  }
}
