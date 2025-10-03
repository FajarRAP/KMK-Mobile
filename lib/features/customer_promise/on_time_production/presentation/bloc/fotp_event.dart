part of 'fotp_bloc.dart';

sealed class FotpEvent extends Equatable {
  const FotpEvent();

  @override
  List<Object> get props => [];
}

final class GetFotpByOrg extends FotpEvent {
  const GetFotpByOrg({
    required this.startDate,
    required this.endDate,
  });

  GetFotpByOrg copyWith({
    String? startDate,
    String? endDate,
  }) {
    return GetFotpByOrg(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String startDate;
  final String endDate;
}
