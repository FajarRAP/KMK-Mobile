import '../exceptions/exceptions.dart';

mixin LocalDataSourceMixin {
  Future<T> handleLocalDataSourceCall<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
