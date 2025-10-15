import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../services/network_info_service.dart';

part 'network_info_state.dart';

class NetworkInfoCubit extends Cubit<NetworkInfoState> {
  NetworkInfoCubit(this._networkInfoService) : super(NetworkInfoInitial()) {
    _connectionSubscription =
        _networkInfoService.onConnectionStatusChanged.listen(
      (isConnected) => isConnected
          ? emit(HasInternetConnection())
          : emit(NoInternetConnection()),
    );
  }

  final NetworkInfoService _networkInfoService;
  StreamSubscription? _connectionSubscription;

  @override
  Future<void> close() {
    _connectionSubscription?.cancel();
    return super.close();
  }
}
