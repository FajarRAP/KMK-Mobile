part of 'date_filter_bloc.dart';

final class DateFilterState extends Equatable {
  const DateFilterState({
    required this.startDate,
    required this.endDate,
  });

  factory DateFilterState.initial() {
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));
    return DateFilterState(startDate: startDate, endDate: endDate);
  }

  final DateTime startDate;
  final DateTime endDate;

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
