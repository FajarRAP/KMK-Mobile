import 'package:equatable/equatable.dart';

import '../enums/enums.dart';

class Failure extends Equatable {
  const Failure({this.type, required this.message, this.code});

  final ErrorType? type;
  final String message;
  final int? code;

  @override
  List<Object?> get props => [type, message, code];
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({super.message = 'Data Not Found', super.code});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}
