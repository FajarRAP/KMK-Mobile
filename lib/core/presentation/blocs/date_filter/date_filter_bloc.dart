import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

part 'date_filter_event.dart';
part 'date_filter_state.dart';

class DateFilterBloc extends Bloc<DateFilterEvent, DateFilterState> {
  DateFilterBloc() : super(DateFilterState.initial()) {
    on<ChangeDateEvent>(_onChangeDate);
    on<ResetDateEvent>(_onResetDateEvent);
    on<ChangeFilterDateEvent>(_onChangeFilterDateEvent);
  }

  DateTime get startDate => state.startDate;
  DateTime get endDate => state.endDate;

  FutureOr<void> _onChangeDate(
    ChangeDateEvent event,
    Emitter<DateFilterState> emit,
  ) {
    emit(state.copyWith(
      startDate: event.startDate,
      endDate: event.endDate,
      selectedWeeklyDate: state.selectedWeeklyDate,
      selectedMonthlyDate: state.selectedMonthlyDate,
      selectedCustomRange: state.selectedCustomRange,
    ));
  }

  FutureOr<void> _onResetDateEvent(
    ResetDateEvent event,
    Emitter<DateFilterState> emit,
  ) {
    emit(DateFilterState.initial());
  }

  FutureOr<void> _onChangeFilterDateEvent(
    ChangeFilterDateEvent event,
    Emitter<DateFilterState> emit,
  ) {
    emit(state.copyWith(
      selectedWeeklyDate: event.selectedWeeklyDate,
      selectedMonthlyDate: event.selectedMonthlyDate,
      selectedCustomRange: event.selectedCustomRange,
    ));
  }
}
