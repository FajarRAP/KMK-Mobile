import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';

part 'customer_promise_event.dart';
part 'customer_promise_state.dart';

class CustomerPromiseBloc
    extends Bloc<CustomerPromiseEvent, CustomerPromiseState> {
  CustomerPromiseBloc({
    required FetchFirstTimeThroughUseCase fetchFirstTimeThroughUseCase,
    required FetchFirstTimeThroughCategoriesUseCase
        fetchFirstTimeThroughCategoriesUseCase,
  })  : _fetchFirstTimeThroughUseCase = fetchFirstTimeThroughUseCase,
        _fetchFirstTimeThroughCategoriesUseCase =
            fetchFirstTimeThroughCategoriesUseCase,
        super(CustomerPromiseInitial()) {
    on<FetchFirstTimeThroughEvent>(_fetchFirstTimeThrough);
    on<FetchFirstTimeThroughCategoryEvent>(_fetchFirstTimeThroughCategory);
    on<TokenExpiredEvent>(_tokenExpired);
  }

  final FetchFirstTimeThroughUseCase _fetchFirstTimeThroughUseCase;
  final FetchFirstTimeThroughCategoriesUseCase
      _fetchFirstTimeThroughCategoriesUseCase;

  var startDate = DateTime.now();
  var endDate = DateTime.now();
  final _firstTimeThroughs = <FirstTimeThroughEntity>[];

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
      (firstTimeThrough) {
        if (_firstTimeThroughs.length == 1) {
          // After got either K1 or K6, fetch the other one
          emit(FetchFirstTimeThroughLoaded(
              List.from(_firstTimeThroughs..add(firstTimeThrough))));
        } else {
          // Fetch first organization, either K1 or K6
          _firstTimeThroughs
            ..clear()
            ..add(firstTimeThrough);
        }
      },
    );
  }

  FutureOr<void> _fetchFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoryEvent event,
      Emitter<CustomerPromiseState> emit) async {
    emit(FetchFirstTimeThroughCategoryLoading());

    final params = FetchFirstTimeThroughCategoriesUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
      category: event.category,
      dataType: event.dataType,
    );
    final result = await _fetchFirstTimeThroughCategoriesUseCase(params);

    result.fold(
      (failure) => emit(FetchFirstTimeThroughCategoryError(failure.message)),
      (categories) => emit(FetchFirstTimeThroughCategoryLoaded(categories)),
    );
  }

  FutureOr<void> _tokenExpired(
          TokenExpiredEvent event, Emitter<CustomerPromiseState> emit) async =>
      emit(TokenExpiredCustomerPromiseState());
}
