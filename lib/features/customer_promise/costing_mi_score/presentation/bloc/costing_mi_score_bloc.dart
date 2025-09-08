import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'costing_mi_score_event.dart';
part 'costing_mi_score_state.dart';

class CostingMiScoreBloc extends Bloc<CostingMiScoreEvent, CostingMiScoreState> {
  CostingMiScoreBloc() : super(CostingMiScoreInitial()) {
    on<CostingMiScoreEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
