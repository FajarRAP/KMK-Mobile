import 'package:dio/dio.dart';

import '../configs/constants/constants.dart';

final dioClient = Dio(
  BaseOptions(
    baseUrl: Constants.apiUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 6),
  ),
);
