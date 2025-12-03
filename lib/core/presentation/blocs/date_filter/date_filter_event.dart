part of 'date_filter_bloc.dart';

sealed class DateFilterEvent extends Equatable {
  const DateFilterEvent();

  @override
  List<Object?> get props => [];
}

final class ChangeDateEvent extends DateFilterEvent {
  ChangeDateEvent({
    required this.startDate,
    required this.endDate,
  });

  final DateTime startDate;
  final DateTime endDate;

  ChangeDateEvent copyWith(
    DateTime? startDate,
    DateTime? endDate,
  ) {
    return ChangeDateEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  List<Object?> get props => [startDate, endDate];
}

final class ResetDateEvent extends DateFilterEvent {}

class ChangeFilterDateEvent extends DateFilterEvent {
  ChangeFilterDateEvent({
    this.selectedWeeklyDate,
    this.selectedMonthlyDate,
    this.selectedCustomRange,
  });

  final DateTime? selectedWeeklyDate;
  final DateTime? selectedMonthlyDate;
  final PickerDateRange? selectedCustomRange;

  @override
  List<Object?> get props =>
      [selectedWeeklyDate, selectedMonthlyDate, selectedCustomRange];
}
