import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/health_and_safety/data/datasources/health_safety_remote_data_sources.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_compliance_summary_model.dart';
import 'package:kmk/features/health_and_safety/data/models/near_miss_by_org/near_miss_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_compliance_summary_entity.dart';
import 'package:kmk/features/health_and_safety/domain/entities/near_miss_by_org/near_miss_entity.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/fetch_audit_compliance_use_case.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/fetch_near_miss_use_case.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late HealthSafetyRemoteDataSourcesImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = HealthSafetyRemoteDataSourcesImpl(client: mockDio);
  });

  group('fetch near miss data sources test', () {
    final params = FetchNearMissUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime(2023, 1, 1),
      endDate: DateTime(2023, 1, 1),
    );
    test(
      'should return NearMissEntity when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'health_and_safety/datasources/success_get_near_miss.json');
        final json = jsonDecode(jsonString);

        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
            (_) async => Response(
                data: json, requestOptions: RequestOptions(), statusCode: 200));

        // Act
        final result = await dataSource.fetchNearMiss(params);

        // Assert
        expect(result, isA<NearMissEntity>());
        expect(result, isNot(isA<NearMissModel>()));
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
      final result = dataSource.fetchNearMiss;

      // Assert
      expect(() => result(params), throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(String);

      // Act
      final result = dataSource.fetchNearMiss;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });

  group('fetch audit compliance summary data sources test', () {
    final params = FetchAuditComplianceUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime(2023, 1, 1),
      endDate: DateTime(2023, 1, 1),
    );
    test(
      'should return AuditComplianceSummaryEntity when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
            'health_and_safety/datasources/success_get_audit_compliance.json');
        final json = jsonDecode(jsonString);

        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
            (_) async => Response(
                data: json, requestOptions: RequestOptions(), statusCode: 200));

        // Act
        final result = await dataSource.fetchAuditCompliance(params);

        // Assert
        expect(result, isA<AuditComplianceSummaryEntity>());
        expect(result, isNot(isA<AuditComplianceSummaryModel>()));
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
      final result = dataSource.fetchAuditCompliance;

      // Assert
      expect(() => result(params), throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(String);

      // Act
      final result = dataSource.fetchAuditCompliance;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });
}
