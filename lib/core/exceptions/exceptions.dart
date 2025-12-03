class CacheException implements Exception {
  const CacheException({
    String? message,
    int? statusCode,
  })  : message = message ?? 'An cache error occurred.',
        code = statusCode ?? 500;

  final String message;
  final int code;
}

class NotFoundException implements Exception {
  const NotFoundException({
    String? message,
    int? statusCode,
  })  : message = message ?? 'Data not found.',
        statusCode = statusCode ?? 404;

  final String message;
  final int statusCode;
}

class InternalException implements Exception {
  const InternalException({
    String? message,
    int? statusCode,
  })  : message = message ?? 'An internal error occurred.',
        code = statusCode ?? 500;

  final String message;
  final int code;
}

class ServerException implements Exception {
  const ServerException({
    String? message,
    int? statusCode,
  })  : message = message ?? 'An error occurred on the server.',
        statusCode = statusCode ?? 500;

  final String message;
  final int statusCode;
}
