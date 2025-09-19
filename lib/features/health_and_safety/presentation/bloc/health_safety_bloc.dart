import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/near_miss_entity.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';

part 'health_safety_event.dart';
part 'health_safety_state.dart';

class HealthSafetyBloc extends Bloc<HealthSafetyEvent, HealthSafetyState> {
  HealthSafetyBloc({
    required FetchNearMissUseCase fetchNearMissUseCase,
  })  : _fetchNearMissUseCase = fetchNearMissUseCase,
        super(HealthSafetyInitial()) {
    on<TokenExpiredEvent>(_tokenExpired);
    on<FetchNearMissEvent>(_fetchNearMiss);
  }

  final FetchNearMissUseCase _fetchNearMissUseCase;

  final _nearMisses = <NearMissEntity>[];
  var startDate = DateTime.now();
  var endDate = DateTime.now();

  FutureOr<void> _fetchNearMiss(
      FetchNearMissEvent event, Emitter<HealthSafetyState> emit) async {
    emit(FetchNearMissLoading());

    final params = FetchNearMissUseCaseParams(
      organizationId: event.organizationId,
      startDate: event.startDate,
      endDate: event.endDate,
    );

    final result = await _fetchNearMissUseCase(params);

    result.fold(
      (failure) => emit(FetchNearMissError(failure.message)),
      (nearMiss) {
        if (_nearMisses.length == 1) {
          // After got either K1 or K6, fetch the other one
          emit(FetchNearMissLoaded(List.from(_nearMisses..add(nearMiss))));
        } else {
          // Fetch first organization, either K1 or K6
          _nearMisses
            ..clear()
            ..add(nearMiss);
        }
      },
    );
  }

  FutureOr<void> _tokenExpired(
          TokenExpiredEvent event, Emitter<HealthSafetyState> emit) async =>
      emit(TokenExpiredHealthSafetyState());
}
