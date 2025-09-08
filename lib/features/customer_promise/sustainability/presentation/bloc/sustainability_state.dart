part of 'sustainability_bloc.dart';

sealed class SustainabilityState extends Equatable {
  const SustainabilityState();

  @override
  List<Object> get props => [];
}

final class SustainabilityInitial extends SustainabilityState {}

final class SustainabilityLoading extends SustainabilityState {}

final class SustainabilitySuccess extends SustainabilityState {
  final SustainabilityByOrganizationEntity data;

  const SustainabilitySuccess({required this.data});
}

final class SustainabilityFailure extends SustainabilityState {
  final String message;

  const SustainabilityFailure({required this.message});
}
