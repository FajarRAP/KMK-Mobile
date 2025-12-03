import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:kmk/features/dashboard/data/models/summary_model.dart';
import 'package:kmk/features/dashboard/domain/entities/summary_entity.dart';
import 'package:kmk/features/dashboard/domain/usecases/fetch_dashboard_summaries_map_use_case.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late DashboardRemoteDataSource dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = DashboardRemoteDataSourceImpl(client: mockDio);
  });

  group('fetch dashboard summaries remote data sources test', () {
    final params = FetchDashboardSummariesMapUseCaseParams(
      startDate: DateTime.now(),
      endDate: DateTime.now(),
      periodCategory: 'Weekly',
    );

    test('should return List<SummaryEntity> when request status code is 200',
        () async {
      // arrange
      final jsonString = fixtureReader(
          'dashboard/datasources/success_get_dashboard_summary.json');
      final json = jsonDecode(jsonString);
      when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(),
          data: json,
          statusCode: 200,
        ),
      );

      // act
      final result = await dataSource.fetchDashboardSummariesMap(params);

      // assert
      expect(result, isA<Map<String, SummaryEntity>>());
      expect(result, isNot(isA<Map<String, SummaryModel>>()));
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
      final result = dataSource.fetchDashboardSummariesMap(params);

      // assert
      await expectLater(result, throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when an unexpected error occurs',
        () async {
      // arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(Exception('Unexpected error happen'));

      // act
      final result = dataSource.fetchDashboardSummariesMap(params);

      // assert
      await expectLater(result, throwsA(isA<InternalException>()));
    });
  });
}
