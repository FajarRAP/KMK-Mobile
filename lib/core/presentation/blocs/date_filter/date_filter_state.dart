part of 'date_filter_bloc.dart';

final class DateFilterState extends Equatable {
  const DateFilterState({
    required this.startDate,
    required this.endDate,
    this.selectedWeeklyDate,
    this.selectedMonthlyDate,
    this.selectedCustomRange,
  });

  factory DateFilterState.initial() {
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month, 1);
    final endDate = DateTime(now.year, now.month + 1, 0);
    return DateFilterState(startDate: startDate, endDate: endDate);
  }

  final DateTime startDate;
  final DateTime endDate;
  final DateTime? selectedWeeklyDate;
  final DateTime? selectedMonthlyDate;
  final PickerDateRange? selectedCustomRange;

  DateFilterState copyWith({
    DateTime? startDate,
    DateTime? endDate,
    DateTime? selectedWeeklyDate,
    DateTime? selectedMonthlyDate,
    PickerDateRange? selectedCustomRange,
  }) {
    return DateFilterState(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      selectedWeeklyDate: selectedWeeklyDate,
      selectedMonthlyDate: selectedMonthlyDate,
      selectedCustomRange: selectedCustomRange,
    );
  }

  @override
  List<Object?> get props => [
        startDate,
        endDate,
        selectedWeeklyDate,
        selectedMonthlyDate,
        selectedCustomRange
      ];
}
