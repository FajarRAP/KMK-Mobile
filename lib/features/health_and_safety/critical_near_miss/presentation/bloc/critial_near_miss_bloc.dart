import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'critial_near_miss_event.dart';
part 'critial_near_miss_state.dart';

class CritialNearMissBloc
    extends Bloc<CritialNearMissEvent, CritialNearMissState> {
  CritialNearMissBloc() : super(CritialNearMissInitial()) {
    on<CritialNearMissEvent>((event, emit) {
      // ...
    });
  }
}
