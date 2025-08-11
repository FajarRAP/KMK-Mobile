import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'setting_ratio_event.dart';
part 'setting_ratio_state.dart';

class SettingRatioBloc extends Bloc<SettingRatioEvent, SettingRatioState> {
  SettingRatioBloc() : super(SettingRatioInitial()) {
    on<SettingRatioEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
