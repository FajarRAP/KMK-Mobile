import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'cost_budget_event.dart';
part 'cost_budget_state.dart';

class CostBudgetBloc extends Bloc<CostBudgetEvent, CostBudgetState> {
  CostBudgetBloc() : super(CostBudgetInitial()) {
    on<CostBudgetEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
