import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';

part 'customer_promise_event.dart';
part 'customer_promise_state.dart';

class CustomerPromiseBloc
    extends Bloc<CustomerPromiseEvent, CustomerPromiseState> {
  CustomerPromiseBloc({
    required FetchFirstTimeThroughUseCase fetchFirstTimeThroughUseCase,
  })  : _fetchFirstTimeThroughUseCase = fetchFirstTimeThroughUseCase,
        super(CustomerPromiseInitial()) {
    on<FetchFirstTimeThroughEvent>(_fetchFirstTimeThrough);
    on<TokenExpiredEvent>((event, emit) => emit(TokenExpiredCustomerPromiseState()));
  }

  final FetchFirstTimeThroughUseCase _fetchFirstTimeThroughUseCase;

  FutureOr<void> _fetchFirstTimeThrough(
    FetchFirstTimeThroughEvent event,
    Emitter<CustomerPromiseState> emit,
  ) async {
    emit(FetchFirstTimeThroughLoading());

    final params = FetchFirstTimeThroughUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );
    final result = await _fetchFirstTimeThroughUseCase(params);

    result.fold(
      (failure) => emit(FetchFirstTimeThroughError(failure.message)),
      (firstTimeThrough) => emit(FetchFirstTimeThroughLoaded(firstTimeThrough)),
    );
  }
}
