import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/employee_data_entity.dart';
import '../repositories/profile_repository.dart';

class GetUserDataUseCase {
  final ProfileRepository profileRepository;

  const GetUserDataUseCase({required this.profileRepository});

  Either<Failure, EmployeeDataEntity> call() {
    return profileRepository.getUserProfile();
  }
}
