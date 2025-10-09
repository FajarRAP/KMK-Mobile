part of 'date_filter_bloc.dart';

sealed class DateFilterEvent extends Equatable {
  const DateFilterEvent();

  @override
  List<Object> get props => [];
}

final class ChangeDate extends DateFilterEvent {
  ChangeDate({
    required this.startDate,
    required this.endDate,
  });

  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object> get props => [startDate, endDate];
}

final class ResetDateEvent extends DateFilterEvent {}
