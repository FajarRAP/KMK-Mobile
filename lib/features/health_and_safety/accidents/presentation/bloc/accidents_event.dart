part of 'accidents_bloc.dart';

sealed class AccidentsEvent extends Equatable {
  const AccidentsEvent();

  @override
  List<Object> get props => [];
}

final class AccidentsByOrganizationFetched extends AccidentsEvent {
  final String startDate;
  final String endDate;
  final UserEntity userEntity;

  const AccidentsByOrganizationFetched({
    required this.startDate,
    required this.endDate,
    required this.userEntity,
  });
}
