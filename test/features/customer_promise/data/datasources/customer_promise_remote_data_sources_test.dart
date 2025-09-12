import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/customer_promise/data/datasources/customer_promise_remote_data_source.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_entity.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_use_case.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late CustomerPromiseRemoteDataSourceImpl dataSource;

  final params = FetchFirstTimeThroughUseCaseParams(
    organizationId: 'org123',
    startDate: DateTime.parse('2023-01-01'),
    endDate: DateTime.parse('2023-01-31'),
  );

  setUp(() {
    mockDio = MockDio();
    dataSource = CustomerPromiseRemoteDataSourceImpl(client: mockDio);
  });

  group('fetch first time through data source', () {
    test(
      'should return FirstTimeThroughEntity when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'customer_promise/success_get_first_time_through.json');
        final json = jsonDecode(jsonString);
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
            (_) async => Response(
                data: json, requestOptions: RequestOptions(), statusCode: 200));

        // Act
        final result = await dataSource.fetchFirstTimeThrough(params);

        // Assert
        expect(result, isA<FirstTimeThroughEntity>());
        expect(result, isNot(isA<FirstTimeThroughModel>()));
      },
    );

    test('should throw ServerException when request status code is not 200',
        () async {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(DioException(
        response: Response(
          data: {'error': 'Server error'},
          requestOptions: RequestOptions(),
          statusCode: 500,
        ),
        requestOptions: RequestOptions(),
      ));

      // Act
      final result = dataSource.fetchFirstTimeThrough;

      // Assert
      expect(() => result(params), throwsA(isA<ServerException>()));
    });

    test('should throw ServerException when response[\'error\'] is true', () {
      // Arrange
      final jsonString =
          fixtureReader('customer_promise/error_get_first_time_through.json');
      final json = jsonDecode(jsonString);

      when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
          (_) async => Response(
              data: json, requestOptions: RequestOptions(), statusCode: 200));

      // Act
      final result = dataSource.fetchFirstTimeThrough;

      // Assert
      expect(() => result(params), throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(UnsupportedError('message'));

      // Act
      final result = dataSource.fetchFirstTimeThrough;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });
}
