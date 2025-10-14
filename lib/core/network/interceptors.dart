import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../features/auth/domain/usecases/get_access_token_use_case.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../di/injections.dart';
import '../exceptions/exceptions.dart';
import '../params/params.dart';
import '../presentation/blocs/date_filter/date_filter_bloc.dart';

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
      'Error status code: ${err.response?.statusCode} \n'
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
  const AuthInterceptor(this._getAccessTokenUseCase);

  final GetAccessTokenUseCase _getAccessTokenUseCase;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.response?.statusCode) {
      case 401:
      case 500:
        injection<DateFilterBloc>().add(ResetDateEvent());
        injection<AuthBloc>().userAccess = null;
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
    final result = await _getAccessTokenUseCase(NoParams());

    result.fold(
      (failure) => null,
      (accessToken) {
        if (accessToken != null) {
          log('accessToken: $accessToken');
          options.headers['Authorization'] = 'Bearer $accessToken';
        }
      },
    );

    options.headers['Accept'] = 'application/json';

    return handler.next(options);
  }
}

class CustomErrorInterceptor extends Interceptor {
  const CustomErrorInterceptor();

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
