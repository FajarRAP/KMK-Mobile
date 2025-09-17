import 'package:equatable/equatable.dart';

class GroupEntity extends Equatable {
  const GroupEntity({
    required this.achievement,
    required this.actual,
    required this.format,
    required this.name,
    required this.target,
    required this.details,
  });

  final String achievement;
  final String actual;
  final String format;
  final String name;
  final String target;
  final List<String> details;

  @override
  List<Object?> get props =>
      [achievement, actual, format, name, target, details];
}
