import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/first_time_through_entity.dart';
import '../usecases/fetch_first_time_through_use_case.dart';

abstract class CustomerPromiseRepository {
  Future<Either<Failure, List<FirstTimeThroughEntity>>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
}
