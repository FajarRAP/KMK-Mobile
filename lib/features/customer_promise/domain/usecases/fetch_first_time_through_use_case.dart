import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/first_time_through_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchFirstTimeThroughUseCase
    implements
        UseCase<List<FirstTimeThroughEntity>,
            FetchFirstTimeThroughUseCaseParams> {
  const FetchFirstTimeThroughUseCase({required this.repository});

  final CustomerPromiseRepository repository;

  @override
  Future<Either<Failure, List<FirstTimeThroughEntity>>> call(
      FetchFirstTimeThroughUseCaseParams params) async {
    return await repository.fetchFirstTimeThrough(params);
  }
}

final class FetchFirstTimeThroughUseCaseParams {
  const FetchFirstTimeThroughUseCaseParams({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}
