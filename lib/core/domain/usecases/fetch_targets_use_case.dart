import 'package:dartz/dartz.dart';

import '../../error/failure.dart';
import '../../params/params.dart';
import '../../usecase/usecase.dart';
import '../entities/target_entity.dart';
import '../repositories/target_repository.dart';

class FetchTargetsUseCase
    implements UseCase<List<TargetEntity>, FetchTargetsUseCaseParams> {
  const FetchTargetsUseCase({required this.targetRepository});

  final TargetRepository targetRepository;

  @override
  Future<Either<Failure, List<TargetEntity>>> call(
      FetchTargetsUseCaseParams params) async {
    return await targetRepository.fetchTargets(params);
  }
}

class FetchTargetsUseCaseParams extends BaseParams {
  const FetchTargetsUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}
