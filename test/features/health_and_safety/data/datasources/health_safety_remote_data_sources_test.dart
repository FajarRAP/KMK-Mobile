import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/health_and_safety/data/datasources/health_safety_remote_data_source.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_compliance_summary_model.dart';
import 'package:kmk/features/health_and_safety/data/models/audit_finding_model.dart';
import 'package:kmk/features/health_and_safety/data/models/near_miss_by_org/near_miss_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_compliance_detailed_entity.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_compliance_summary_entity.dart';
import 'package:kmk/features/health_and_safety/domain/entities/audit_finding_entity.dart';
import 'package:kmk/features/health_and_safety/domain/entities/near_miss_by_org/near_miss_entity.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/fetch_audit_compliance_details_use_case.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/fetch_audit_compliance_use_case.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/fetch_audit_findings_use_case.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/fetch_near_miss_use_case.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late HealthSafetyRemoteDataSourceImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = HealthSafetyRemoteDataSourceImpl(client: mockDio);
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
          'health_and_safety/datasources/success_get_audit_compliance.json',
        );
        final json = jsonDecode(jsonString);

        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
          (_) async => Response(
            data: json,
            requestOptions: RequestOptions(),
            statusCode: 200,
          ),
        );

        // Act
        final result = await dataSource.fetchAuditCompliance(params);

        // Assert
        expect(result, isA<AuditComplianceSummaryEntity>());
        expect(result, isNot(isA<AuditComplianceSummaryModel>()));
      },
    );

    test(
      'should throw ServerException when request status code is not 200',
      () async {
        // Arrange
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenThrow(
          DioException(
            response: Response(
              data: {'error': 'Server error'},
              requestOptions: RequestOptions(),
              statusCode: 500,
            ),
            requestOptions: RequestOptions(),
          ),
        );

        // Act
        final result = dataSource.fetchAuditCompliance;

        // Assert
        expect(() => result(params), throwsA(isA<ServerException>()));
      },
    );

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(String);

      // Act
      final result = dataSource.fetchAuditCompliance;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });

  group('fetch audit findings remote data sources test', () {
    final params = FetchAuditFindingsUseCaseParams(
      organizationId: 'org123',
      startDate: DateTime(2023, 1, 1),
      endDate: DateTime(2023, 1, 1),
    );

    test(
      'should return List<AuditFindingEntity> when request status code is 200',
      () async {
        // arrange
        final jsonString = fixtureReader(
          'health_and_safety/datasources/success_get_audit_findings.json',
        );
        final json = jsonDecode(jsonString);
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(),
            data: json,
            statusCode: 200,
          ),
        );

        // act
        final result = await dataSource.fetchAuditFindings(params);

        // assert
        expect(result, isA<List<AuditFindingEntity>>());
        expect(result, isNot(isA<List<AuditFindingModel>>()));
      },
    );

    test(
      'should throw ServerException when request status code is not 200',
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
        final result = dataSource.fetchAuditFindings(params);

        // assert
        await expectLater(result, throwsA(isA<ServerException>()));
      },
    );

    test(
      'should throw InternalException when an unexpected error occurs',
      () async {
        // arrange
        when(
          () => mockDio.post(any(), data: any(named: 'data')),
        ).thenThrow(const InternalException());

        // act
        final result = dataSource.fetchAuditFindings(params);

        // assert
        await expectLater(result, throwsA(isA<InternalException>()));
      },
    );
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
          'health_and_safety/datasources/success_get_near_miss.json',
        );
        final json = jsonDecode(jsonString);

        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
          (_) async => Response(
            data: json,
            requestOptions: RequestOptions(),
            statusCode: 200,
          ),
        );

        // Act
        final result = await dataSource.fetchNearMiss(params);

        // Assert
        expect(result, isA<NearMissEntity>());
        expect(result, isNot(isA<NearMissModel>()));
      },
    );

    test(
      'should throw ServerException when request status code is not 200',
      () async {
        // Arrange
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenThrow(
          DioException(
            response: Response(
              data: {'error': 'Server error'},
              requestOptions: RequestOptions(),
              statusCode: 500,
            ),
            requestOptions: RequestOptions(),
          ),
        );

        // Act
        final result = dataSource.fetchNearMiss;

        // Assert
        expect(() => result(params), throwsA(isA<ServerException>()));
      },
    );

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(String);

      // Act
      final result = dataSource.fetchNearMiss;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });

  group('fetch audit compliance details remote data source', () {
    const tResult = [
      AuditComplianceDetailedEntity(
        order: 1,
        date: '2025-08-07',
        description:
            'It was found that the UV machine cooling system required repair, and although mechanics had been informed, there was no evidence ensuring that the machine cover was properly installed before operation',
        area: 'Plant D7',
        actionPlan:
            'Communication to mechanics regarding the repair of the UV machine cooling system could be improved by establishing documented evidence and routine verification to ensure that the machine cover is always installed before operation',
        personInCharge: 'Mechanic Plant D7',
        dueDate: '2025-08-11',
        actionStatus: 'DONE',
        photoUrl: '3d80dd20db8eaeb820250908114234.sci',
        category: 'MESH',
        type: 'MESH August',
      ),
      AuditComplianceDetailedEntity(
        order: 2,
        date: '2025-08-14',
        description:
            'It was observed that employees handling chemicals were not wearing masks as required. This condition does not comply with the company&rsquo;s PPE procedure and occupational health &amp; safety requirements.',
        area: 'Plant D5',
        actionPlan:
            'Conducting regular meetings with team members regarding the implementation of PPE could help improve awareness and ensure consistent mask usage when handling chemicals',
        personInCharge: 'Leader Line UV - Plant D5',
        dueDate: '2025-08-22',
        actionStatus: 'DONE',
        photoUrl: '77b568ab41ff1ba320250908114417.sci',
        category: 'MESH',
        type: 'MESH August',
      ),
    ];
    final params = FetchAuditComplianceDetailsUseCaseParams(
      organizationId: 'K1',
      category: 'MESH',
      indexName: 'MESH AUGUST',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );

    test(
      'should return List<AuditComplianceDetailedEntity> when request status code is 200',
      () async {
        // Arrange
        final jsonString = fixtureReader(
          'health_and_safety/datasources/success_get_audit_compliance_detail.json',
        );
        final json = jsonDecode(jsonString);

        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
          (_) async => Response(
            data: json,
            requestOptions: RequestOptions(),
            statusCode: 200,
          ),
        );

        // Act
        final result = await dataSource.fetchAuditComplianceDetails(params);

        // Assert
        expect(result, tResult);
        expect(result, isNot(isA<List<NearMissModel>>()));
      },
    );

    test(
      'should throw ServerException when request status code is not 200',
      () async {
        // Arrange
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenThrow(
          DioException(
            response: Response(
              data: {'error': 'Server error'},
              requestOptions: RequestOptions(),
              statusCode: 500,
            ),
            requestOptions: RequestOptions(),
          ),
        );

        // Act
        final result = dataSource.fetchAuditComplianceDetails;

        // Assert
        expect(() => result(params), throwsA(isA<ServerException>()));
      },
    );

    test('should throw InternalException when error is not from server', () {
      // Arrange
      when(
        () => mockDio.post(any(), data: any(named: 'data')),
      ).thenThrow(String);

      // Act
      final result = dataSource.fetchAuditComplianceDetails;

      // Assert
      expect(() => result(params), throwsA(isA<InternalException>()));
    });
  });
}
