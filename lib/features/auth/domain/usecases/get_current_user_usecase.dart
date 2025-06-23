import 'package:dartz/dartz.dart';
import 'package:kmk/core/params/params.dart';
import 'package:kmk/core/usecase/usecase.dart';

class GetCurrentUserUseCase implements UseCase<Either, LoginParams> {
  @override
  Future<Either> call({LoginParams? params}) {
    // TODO: implement call
    throw UnimplementedError();
  }
}
