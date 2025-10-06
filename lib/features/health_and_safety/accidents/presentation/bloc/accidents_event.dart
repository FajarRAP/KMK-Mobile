part of 'accidents_bloc.dart';

sealed class AccidentsEvent extends Equatable {
  const AccidentsEvent();

  @override
  List<Object> get props => [];
}

final class AccidentsByOrganizationFetched extends AccidentsEvent {
  const AccidentsByOrganizationFetched({
    required this.startDate,
    required this.endDate,
    required this.user,
  });

  AccidentsByOrganizationFetched copWith({
    String? startDate,
    String? endDate,
    UserEntity? user,
  }) {
    return AccidentsByOrganizationFetched(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      user: user ?? this.user,
    );
  }

  final String startDate;
  final String endDate;
  final UserEntity user;
}
