import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'ftt_event.dart';
part 'ftt_state.dart';

class FttBloc extends Bloc<FttEvent, FttState> {
  FttBloc() : super(FttInitial()) {
    on<FttEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
