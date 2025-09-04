import 'package:dartz/dartz.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/threshold/threshold_entity.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/repositories/sustainability_repository.dart';

class GetSustainabilityThresholdsUseCase {
  final SustainabilityRepository sustainabilityRepository;

  GetSustainabilityThresholdsUseCase({required this.sustainabilityRepository});

  Future<Either<Failure, List<ThresholdEntity>>> call(
    ThresholdParams params,
  ) async {
    return await sustainabilityRepository.getSustainabilityThreshold(params);
  }
}
