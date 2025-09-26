import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/sustainability_detail_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchSustainabilityDetailUseCase
    implements
        UseCase<List<SustainabilityDetailEntity>,
            FetchSustainabilityDetailUseCaseParams> {
  const FetchSustainabilityDetailUseCase({required this.repository});

  final CustomerPromiseRepository repository;

  @override
  Future<Either<Failure, List<SustainabilityDetailEntity>>> call(
      FetchSustainabilityDetailUseCaseParams params) async {
    return await repository.fetchSustainabilityDetails(params);
  }
}

class FetchSustainabilityDetailUseCaseParams extends BaseParams {
  const FetchSustainabilityDetailUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.bucketName,
    required this.groupName,
  });

  final String bucketName;
  final String groupName;
}
