part of 'fotp_bloc.dart';

sealed class FotpEvent extends Equatable {
  const FotpEvent();

  @override
  List<Object> get props => [];
}

final class GetFotpByOrg extends FotpEvent {
  GetFotpByOrg({
    required this.startDate,
    required this.endDate,
  });

  final String startDate;
  final String endDate;
}
