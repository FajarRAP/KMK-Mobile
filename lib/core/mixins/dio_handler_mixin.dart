import 'dart:io';

import 'package:dio/dio.dart';

import '../exceptions/exceptions.dart';
import '../shared/shared_methods.dart';

mixin DioHandlerMixin {
  Future<T> handleDioCall<T>(Future<T> Function() call) async {
    try {
      final result = await call();

      return result;
    } on DioException catch (de) {
      throw handleDioException(de);
    } on NotFoundException catch (_) {
      rethrow;
    } on ServerException catch (_) {
      rethrow;
    } on SocketException catch (_) {
      rethrow;
    } catch (e) {
      throw InternalException(message: '$e');
    }
  }
}
