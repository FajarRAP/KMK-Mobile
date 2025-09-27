part of 'date_filter_bloc.dart';

final class DateFilterState extends Equatable {
  factory DateFilterState.initial() {
    final now = DateTime.now();
    final startDate = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));
    return DateFilterState(startDate: startDate, endDate: endDate);
  }

  const DateFilterState({
    this.startDate,
    this.endDate,
  });

  final DateTime? startDate;
  final DateTime? endDate;

  DateFilterState copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return DateFilterState(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  List<Object?> get props => [startDate, endDate];
}
