import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/data/datasources/remote/target_remote_data_source.dart';
import 'package:kmk/core/domain/entities/target_entity.dart';
import 'package:kmk/core/domain/usecases/fetch_targets_use_case.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/core/shared/shared_methods.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late TargetRemoteDataSourceImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = TargetRemoteDataSourceImpl(dio: mockDio);
  });

  group('fetch targets remote data source test', () {
    const tTargets = <TargetEntity>[
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'CoNCP',
          targetName: 'CoNCP',
          yearTarget: 0,
          monthTarget: 0.0567),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'QUALITY',
          targetName: 'QC',
          yearTarget: 0,
          monthTarget: 100),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Absenteeism Rate',
          yearTarget: 0,
          monthTarget: 5.52),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Carbon Emission / Pr',
          yearTarget: 0,
          monthTarget: 0.52),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Compliance',
          yearTarget: 0,
          monthTarget: 100),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'COSMA',
          yearTarget: 0,
          monthTarget: 71),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Energy Recovery',
          yearTarget: 0,
          monthTarget: 54.66),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Energy Usage / Pr',
          yearTarget: 0,
          monthTarget: 2.38),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Gender Equity index',
          yearTarget: 0,
          monthTarget: 100),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Injury Illness Rate',
          yearTarget: 0,
          monthTarget: 0.11),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'LTIR',
          yearTarget: 0,
          monthTarget: 0.31),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Safe Machine Rate',
          yearTarget: 0,
          monthTarget: 100),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Safety Facilitator Rate',
          yearTarget: 0,
          monthTarget: 2.1),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Turnover Rate',
          yearTarget: 0,
          monthTarget: 1.5),
      TargetEntity(
          organizationId: 'K1',
          periodMonth: '2025-08',
          category: 'SUSTAINABILITY',
          targetName: 'Waste / Pr',
          yearTarget: 0,
          monthTarget: 0.13),
    ];
    final params = FetchTargetsUseCaseParams(
        organizationId: 'K1',
        startDate: DateTime.now(),
        endDate: DateTime.now());

    test('should return List<TargetEntity> when request successful', () async {
      // arrange
      final jsonString = fixtureReader('core/datasources/get_targets.json');
      final json = jsonDecode(jsonString);
      when(() => mockDio.post('basic/target', data: {
                'orgId': params.organizationId,
                'startDate': params.startDate.toYmdFormat,
                'endDate': params.endDate.toYmdFormat,
              }))
          .thenAnswer((_) async => Response(
              requestOptions: RequestOptions(), data: json, statusCode: 200));

      // act
      final result = await dataSource.fetchTargets(params);

      // assert
      expect(result, tTargets);
    });

    test('should throw ServerException when request status code is not 2xx',
        () async {
      // arrange
      when(() => mockDio.post('basic/target', data: {
            'orgId': params.organizationId,
            'startDate': params.startDate.toYmdFormat,
            'endDate': params.endDate.toYmdFormat,
          })).thenThrow(DioException(
        requestOptions: RequestOptions(),
        response: Response(
          requestOptions: RequestOptions(),
          data: {'message': 'Unauthorized'},
          statusCode: 401,
        ),
      ));

      // act
      final future = dataSource.fetchTargets(params);

      // assert
      await expectLater(future, throwsA(isA<ServerException>()));
    });
  });
}
