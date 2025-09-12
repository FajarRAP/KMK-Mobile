import '../enums/enums.dart';

class Failure {
  final ErrorType? type;
  final String message;
  final int? code;

  const Failure({this.type, required this.message, this.code});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}
