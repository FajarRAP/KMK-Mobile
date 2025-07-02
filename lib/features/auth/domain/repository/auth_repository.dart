import 'package:dartz/dartz.dart';
import 'package:kmk/core/params/params.dart';

abstract class AuthRepository {
  Future<Either> login(LoginParams params);
}
