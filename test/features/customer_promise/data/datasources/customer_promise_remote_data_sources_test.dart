import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/customer_promise/data/datasources/customer_promise_remote_data_source.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_category_model.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_model.dart';
import 'package:kmk/features/customer_promise/data/models/sustainability_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_category_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/sustainability_detail_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/sustainability_entity.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_categories_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_sustainability_detail_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_sustainability_use_case.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late CustomerPromiseRemoteDataSourceImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = CustomerPromiseRemoteDataSourceImpl(client: mockDio);
  });

  group('fetch first time through data sources test', () {
    final params = FetchFirstTimeThroughUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime.parse('2023-01-01'),
      endDate: DateTime.parse('2023-01-31'),
    );
    test(
      'should return FirstTimeThroughEntity when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'customer_promise/datasources/success_get_first_time_through.json');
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

  group('fetch first time through category data sources test', () {
    final params = FetchFirstTimeThroughCategoriesUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime.parse('2023-01-01'),
      endDate: DateTime.parse('2023-01-31'),
      category: 'categoryA',
      dataType: 'type1',
    );
    test(
      'should return FirstTimeThroughCategoryEntity when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'customer_promise/datasources/success_get_first_time_through_by_category.json');
        final json = jsonDecode(jsonString);
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
            (_) async => Response(
                data: json, requestOptions: RequestOptions(), statusCode: 200));

        // Act
        final result = await dataSource.fetchFirstTimeThroughCategories(params);

        // Assert
        expect(result, isA<List<FirstTimeThroughCategoryEntity>>());
        expect(result, isNot(isA<List<FirstTimeThroughCategoryModel>>()));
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
      final result = dataSource.fetchFirstTimeThroughCategories;

      // Assert
      expect(() => result(params), throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(UnsupportedError('message'));

      // Act
      final result = dataSource.fetchFirstTimeThroughCategories;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });

  group('fetch sustainability data sources test', () {
    final params = FetchSustainabilityUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime.parse('2023-01-01'),
      endDate: DateTime.parse('2023-01-31'),
    );
    test(
      'should return SustainabilityEntity when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'customer_promise/datasources/success_get_sustainability.json');
        final json = jsonDecode(jsonString);
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
            (_) async => Response(
                data: json, requestOptions: RequestOptions(), statusCode: 200));

        // Act
        final result = await dataSource.fetchSustainability(params);

        // Assert
        expect(result, isA<SustainabilityEntity>());
        expect(result, isNot(isA<SustainabilityModel>()));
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
      final result = dataSource.fetchSustainability;

      // Assert
      expect(() => result(params), throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(UnsupportedError('message'));

      // Act
      final result = dataSource.fetchSustainability;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });

  group('fetch sustainability detail remote data sources test', () {
    final params = FetchSustainabilityDetailUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime.parse('2023-01-01'),
      endDate: DateTime.parse('2023-01-31'),
      bucketName: 'bucket1',
      groupName: 'group1',
    );

    test(
        'should return List<SustainabilityDetailEntity> when request status code is 200',
        () async {
      // arrange
      final jsonString = fixtureReader(
          'customer_promise/datasources/success_get_sustainability_detail_cosma.json');
      final json = jsonDecode(jsonString);
      when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(),
          data: json,
          statusCode: 200,
        ),
      );

      // act
      final result = await dataSource.fetchSustainabilityDetails(params);

      // assert
      expect(result, isA<List<SustainabilityDetailEntity>>());
    });

    test('should throw ServerException when request status code is not 200',
        () async {
      // arrange
      when(() => mockDio.post(any(), data: any(named: 'data'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          response: Response(
            requestOptions: RequestOptions(),
            data: {'message': 'Unauthorized'},
            statusCode: 401,
          ),
        ),
      );

      // act
      final result = dataSource.fetchSustainabilityDetails(params);

      // assert
      await expectLater(result, throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when an unexpected error occurs',
        () async {
      // arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(const InternalException());

      // act
      final result = dataSource.fetchSustainabilityDetails(params);

      // assert
      await expectLater(result, throwsA(isA<InternalException>()));
    });
  });
}
