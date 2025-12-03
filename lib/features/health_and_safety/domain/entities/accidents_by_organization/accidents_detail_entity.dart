import 'package:equatable/equatable.dart';

class AccidentsDetailEntity extends Equatable {
  const AccidentsDetailEntity({
    required this.location,
    required this.medium,
    required this.serious,
    required this.fatality,
  });

  factory AccidentsDetailEntity.empty(String location) {
    return AccidentsDetailEntity(
      location: location,
      medium: 0,
      serious: 0,
      fatality: 0,
    );
  }

  final String location;
  final int medium, serious, fatality;

  @override
  List<Object?> get props => [location, medium, serious, fatality];
}
