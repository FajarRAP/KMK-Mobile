import 'package:equatable/equatable.dart';

class NearMissDetailEntity extends Equatable {
  const NearMissDetailEntity({
    required this.location,
    required this.opened,
    required this.closed,
  });

  final String location;
  final int opened;
  final int closed;

  List<Object?> get props => [location, opened, closed];
}
