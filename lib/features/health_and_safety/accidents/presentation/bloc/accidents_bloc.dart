import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'accidents_event.dart';
part 'accidents_state.dart';

class AccidentsBloc extends Bloc<AccidentsEvent, AccidentsState> {
  AccidentsBloc() : super(AccidentsInitial()) {
    on<AccidentsEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
