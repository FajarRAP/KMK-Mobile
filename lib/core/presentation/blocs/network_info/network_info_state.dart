part of 'network_info_cubit.dart';

sealed class NetworkInfoState extends Equatable {
  const NetworkInfoState();

  @override
  List<Object> get props => [];
}

final class NetworkInfoInitial extends NetworkInfoState {}

class HasInternetConnection extends NetworkInfoState {}

class NoInternetConnection extends NetworkInfoState {}
