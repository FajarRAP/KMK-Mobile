import 'package:internet_connection_checker/internet_connection_checker.dart';

abstract interface class NetworkInfoService {
  Future<bool> get hasConnection;
  Stream<bool> get onConnectionStatusChanged;
}

class NetworkInfoServiceImpl implements NetworkInfoService {
  const NetworkInfoServiceImpl({required this.internetConnectionChecker});

  final InternetConnectionChecker internetConnectionChecker;

  @override
  Future<bool> get hasConnection => internetConnectionChecker.hasConnection;

  @override
  Stream<bool> get onConnectionStatusChanged =>
      internetConnectionChecker.onStatusChange
          .map((event) => event == InternetConnectionStatus.connected);
}
