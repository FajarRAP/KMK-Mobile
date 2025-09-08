import 'package:kmk/core/enums/enums.dart';

class Failure {
  final ErrorType? type;
  final String message;
  final int? code;

  const Failure({this.type, required this.message, this.code});
}
