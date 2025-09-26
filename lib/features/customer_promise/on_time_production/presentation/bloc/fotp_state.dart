part of 'fotp_bloc.dart';

sealed class FotpState extends Equatable {
  const FotpState();

  @override
  List<Object> get props => [];
}

final class FotpInitial extends FotpState {}

final class FotpLoading extends FotpState {}

final class FotpLoaded extends FotpState {
  FotpLoaded({
    required this.k1FotpsData,
    required this.k1ThresholdsData,
    required this.k6FotpsData,
    required this.k6ThresholdsData,
  });

  final List<FotpByOrgEntity> k1FotpsData;
  final List<ThresholdEntity> k1ThresholdsData;
  final List<FotpByOrgEntity> k6FotpsData;
  final List<ThresholdEntity> k6ThresholdsData;

  @override
  List<Object> get props => [
        k1FotpsData,
        k1ThresholdsData,
        k6FotpsData,
        k6ThresholdsData,
      ];
}

final class FotpError extends FotpState {
  FotpError({required this.message});

  final String message;

  @override
  List<Object> get props => [message];
}
