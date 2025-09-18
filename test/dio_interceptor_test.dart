import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/network/interceptors.dart';
import 'package:mocktail/mocktail.dart';

import 'fixtures/fixture_reader.dart';

class MockResponse extends Mock implements Response<dynamic> {}

class MockDioException extends Mock implements DioException {}

class MockInterceptorHandler extends Mock
    implements ResponseInterceptorHandler {}

void main() {
  late CustomErrorInterceptor interceptor;
  late MockResponse mockResponse;
  late MockInterceptorHandler mockHandler;

  setUpAll(() {
    registerFallbackValue(MockResponse());
    registerFallbackValue(MockDioException());
  });

  setUp(() {
    interceptor = CustomErrorInterceptor();
    mockResponse = MockResponse();
    mockHandler = MockInterceptorHandler();
  });

  group('CustomErrorInterceptor test', () {
    test(
      'should reject with a DioException containing ServerException when response data has "error": true',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'health_and_safety/datasources/error_get_near_miss.json');
        final json = jsonDecode(jsonString);
        final requestOptions = RequestOptions(path: '/test');

        when(() => mockResponse.data).thenReturn(json);
        when(() => mockResponse.requestOptions).thenReturn(requestOptions);

        // Act
        interceptor.onResponse(mockResponse, mockHandler);

        // Assert
        verifyNever(() => mockHandler.next(any()));

        final captured =
            verify(() => mockHandler.reject(captureAny())).captured;

        expect(captured.first, isA<DioException>());
      },
    );
  });
}
