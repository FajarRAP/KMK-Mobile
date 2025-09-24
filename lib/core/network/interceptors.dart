import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/customer_promise/presentation/bloc/customer_promise_bloc.dart'
    as cpb;
import '../../features/health_and_safety/presentation/bloc/health_safety_bloc.dart'
    as hsb;
import '../configs/constants/hive_box.dart';
import '../di/injections.dart';
import '../exceptions/exceptions.dart';

/// This interceptor is used to show request and response logs
class LoggerInterceptor extends Interceptor {
  final logger = Logger(
    printer: PrettyPrinter(methodCount: 0, colors: true, printEmojis: true),
  );

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';
    logger.e('${options.method} request ==> $requestPath'); // error log
    logger.d(
      'Error type: ${err.error} \n '
      'Error message: ${err.message}',
    ); //Debug log
    handler.next(err); // continue with the Error
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final requestPath = options.path;

    logger.i('${options.method} request ==> $requestPath'); // info log
    handler.next(options); // continue with the Request
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d(
      'STATUSCODE: ${response.statusCode} \n '
      'STATUSMESSAGE: ${response.statusMessage} \n'
      'HEADERS: ${response.headers} \n'
      'Data: ${response.data}',
    ); // debug log
    handler.next(response); // continue with the response
  }
}

class AuthInterceptor extends Interceptor {
  final HiveInterface _hive = injection<HiveInterface>();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.response?.statusCode) {
      case 401:
      case 500:
        final accessTokenBox = _hive.box(HiveBox.accessTokenBox);
        accessTokenBox.delete(HiveBox.getAccessTokenKey);
        injection.get<cpb.CustomerPromiseBloc>().add(cpb.TokenExpiredEvent());
        injection.get<hsb.HealthSafetyBloc>().add(hsb.TokenExpiredEvent());
        injection<AuthBloc>()
          ..add(const TokenExpiredEvent())
          ..add(const LogoutEvent());
        break;
    }

    return handler.reject(err);
  }

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final accessTokenBox = _hive.box(HiveBox.accessTokenBox);
    final accessToken = accessTokenBox.get(HiveBox.getAccessTokenKey);

    if (accessToken != null) {
      log('accessToken: $accessToken');
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    options.headers['Accept'] = 'application/json';

    return handler.next(options);
  }
}

class CustomErrorInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final data = response.data;
    final isMap = data is Map<String, dynamic>;

    if (!isMap) return handler.next(response);

    if (!data.containsKey('error') || !data['error']) {
      return handler.next(response);
    }

    if ('${data['message']}'.toLowerCase().contains('data not found')) {
      return handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: const NotFoundException(),
        ),
      );
    }

    return handler.reject(
      DioException(
        requestOptions: response.requestOptions,
        response: response,
        error: const ServerException(),
      ),
    );
  }
}
