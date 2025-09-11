part of 'sustainability_bloc.dart';

sealed class SustainabilityState extends Equatable {
  const SustainabilityState();

  @override
  List<Object> get props => [];
}

final class SustainabilityInitial extends SustainabilityState {}

final class SustainabilityLoading extends SustainabilityState {}

final class SustainabilitySuccess extends SustainabilityState {
  final SustainabilityByOrganizationEntity dataK1;
  final SustainabilityByOrganizationEntity dataK6;

  const SustainabilitySuccess({required this.dataK1, required this.dataK6});
}

final class SustainabilityFailure extends SustainabilityState {
  final String message;

  const SustainabilityFailure({required this.message});
}
