part of 'health_safety_bloc.dart';

sealed class HealthSafetyState extends Equatable {
  const HealthSafetyState();

  @override
  List<Object> get props => [];
}

final class HealthSafetyInitial extends HealthSafetyState {}

class FetchNearMiss extends HealthSafetyState {}

class FetchNearMissLoading extends FetchNearMiss {}

class FetchNearMissLoaded extends FetchNearMiss {
  FetchNearMissLoaded(this.nearMisses);

  final List<NearMissEntity> nearMisses;

  @override
  List<Object> get props => [nearMisses];
}

class FetchNearMissError extends FetchNearMiss {
  FetchNearMissError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class TokenExpiredHealthSafetyState extends HealthSafetyState {}
