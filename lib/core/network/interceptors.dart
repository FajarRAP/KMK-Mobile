import 'package:dio/dio.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/core/di/injections.dart';
import 'package:logger/logger.dart';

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
    final requestPath = '${options.baseUrl}${options.path}';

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
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final accessTokenBox = _hive.box(HiveBox.accessTokenBox);
    final accessToken = accessTokenBox.get(HiveBox.getAccessTokenKey);

    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    options.headers['Accept'] = 'application/json';

    return handler.next(options); //continue
  }
}
