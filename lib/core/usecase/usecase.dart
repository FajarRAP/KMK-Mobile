import 'package:dartz/dartz.dart';

import '../error/failure.dart';

abstract class UseCase<ReturnType, Params> {
  Future<Either<Failure, ReturnType>> call(Params params);
}

abstract interface class SyncUseCase<ReturnType, Params> {
  Either<Failure, ReturnType> call(Params params);
}
