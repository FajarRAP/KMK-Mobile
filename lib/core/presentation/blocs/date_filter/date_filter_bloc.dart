import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'date_filter_event.dart';
part 'date_filter_state.dart';

class DateFilterBloc extends Bloc<DateFilterEvent, DateFilterState> {
  DateFilterBloc() : super(DateFilterState.initial()) {
    on<ChangeDate>(_onChangeDate);
    on<ResetDateEvent>(_onResetDateEvent);
  }

  DateTime get startDate => state.startDate;
  DateTime get endDate => state.endDate;

  FutureOr<void> _onChangeDate(
    ChangeDate event,
    Emitter<DateFilterState> emit,
  ) {
    emit(DateFilterState(
      startDate: event.startDate,
      endDate: event.endDate,
    ));
  }

  FutureOr<void> _onResetDateEvent(
    ResetDateEvent event,
    Emitter<DateFilterState> emit,
  ) {
    emit(DateFilterState.initial());
  }
}
