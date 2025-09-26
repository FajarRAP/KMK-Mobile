part of 'sustainability_bloc.dart';

sealed class SustainabilityEvent extends Equatable {
  const SustainabilityEvent();

  @override
  List<Object> get props => [];
}

final class SustainabilityGetDataByOrganization extends SustainabilityEvent {
  final String startDate;
  final String endDate;
  final UserEntity userEntity;

  const SustainabilityGetDataByOrganization({
    required this.startDate,
    required this.endDate,
    required this.userEntity,
  });
}
