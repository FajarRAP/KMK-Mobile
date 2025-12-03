import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/health_and_safety/data/datasources/health_safety_local_data_source.dart';
import 'package:kmk/features/health_and_safety/data/models/accidents_by_organization/accidents_summary_model.dart';
import 'package:kmk/features/health_and_safety/data/models/accidents_details/accidents_detail_model.dart';
import 'package:kmk/features/health_and_safety/domain/entities/accidents_by_organization/accidents_detail_entity.dart';
import 'package:kmk/features/health_and_safety/domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import 'package:kmk/features/health_and_safety/domain/entities/accidents_details/accidents_detail_entity.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/get_accidents_by_organization_use_case.dart';
import 'package:kmk/features/health_and_safety/domain/usecases/get_accidents_details_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockHiveInterface extends Mock implements HiveInterface {}

class MockBox<T> extends Mock implements Box<T> {}

void main() {
  late MockHiveInterface mockHive;
  late HealthSafetyLocalDataSourceImpl dataSource;
  late MockBox mockBox;

  setUp(() {
    mockBox = MockBox();
    mockHive = MockHiveInterface();
    dataSource = HealthSafetyLocalDataSourceImpl(hive: mockHive);
  });

  group('cache accidents by organization local data source', () {
    const tEntity = AccidentsSummaryEntity(
      medium: 10,
      serious: 5,
      fatality: 1,
      details: [
        AccidentsDetailEntity(
          location: 'location',
          medium: 0,
          serious: 0,
          fatality: 0,
        ),
      ],
    );

    final params = GetAccidentsByOrganizationUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );

    test(
        'should call box and put method one time each when cacheAccidentsByOrganization() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.put('L1.ACCIDENTS.${params.organizationId}',
          AccidentsSummaryModel.fromEntity(tEntity))).thenAnswer((_) async {});

      // Act
      await dataSource.cacheAccidentsByOrganization(params, tEntity);

      // Assert
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.put('L1.ACCIDENTS.${params.organizationId}',
          AccidentsSummaryModel.fromEntity(tEntity))).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occur', () {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenThrow(Exception());

      // Act
      final call = dataSource.cacheAccidentsByOrganization;

      // Assert
      expect(() => call(params, tEntity), throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get accidents by organization local data source', () {
    final params = GetAccidentsByOrganizationUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    const tEntity = AccidentsSummaryEntity(
      medium: 10,
      serious: 5,
      fatality: 1,
      details: [
        AccidentsDetailEntity(
          location: 'location',
          medium: 0,
          serious: 0,
          fatality: 0,
        ),
      ],
    );
    final tDefaultValue = AccidentsSummaryEntity.empty([]);

    test(
        'should return AccidentsSummaryEntity and call box and get method one time each when getAccidentsByOrganization() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.ACCIDENTS.${params.organizationId}',
              defaultValue: tDefaultValue))
          .thenReturn(AccidentsSummaryModel.fromEntity(tEntity));

      // Act
      final result = await dataSource.getAccidentsByOrganization(params);

      // Assert
      expect(result, tEntity);
      expect(result, isNot(isA<AccidentsSummaryModel>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.ACCIDENTS.${params.organizationId}',
          defaultValue: tDefaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.ACCIDENTS.${params.organizationId}',
          defaultValue: tDefaultValue)).thenReturn(tDefaultValue);

      // Act
      final result = await dataSource.getAccidentsByOrganization(params);

      // Assert
      expect(result, tDefaultValue);
      expect(result, isNot(isA<AccidentsSummaryModel>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.ACCIDENTS.${params.organizationId}',
          defaultValue: tDefaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('cache accidents details local data source', () {
    const tEntity = AccidentsDetailL2Entity(
      no: 1,
      caseId: 'caseId',
      occuredDate: 'occuredDate',
      caseDescription: 'caseDescription',
      location: 'location',
      type: 'type',
      personInvolve: 'personInvolve',
      status: 'status',
      updates: 'updates',
    );

    const tEntities = [tEntity];

    final params = GetAccidentsDetailsUseCaseParams(
      organizationId: 'K1',
      location: 'location',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );

    test(
        'should call box and put method one time each when cacheAccidentsDetails() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.put(
              'L2.ACCIDENTS.${params.organizationId}.${params.location}',
              tEntities.map(AccidentsDetailL2Model.fromEntity).toList()))
          .thenAnswer((_) async {});

      // Act
      await dataSource.cacheAccidentsDetails(params, tEntities);

      // Assert
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.put(
          'L2.ACCIDENTS.${params.organizationId}.${params.location}',
          tEntities.map(AccidentsDetailL2Model.fromEntity).toList())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occur', () {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenThrow(Exception());

      // Act
      final call = dataSource.cacheAccidentsDetails;

      // Assert
      expect(() => call(params, tEntities), throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get accidents details data source', () {
    final params = GetAccidentsDetailsUseCaseParams(
      organizationId: 'K1',
      location: 'location',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    const tEntity = AccidentsDetailL2Entity(
      no: 1,
      caseId: 'caseId',
      occuredDate: 'occuredDate',
      caseDescription: 'caseDescription',
      location: 'location',
      type: 'type',
      personInvolve: 'personInvolve',
      status: 'status',
      updates: 'updates',
    );

    const tEntities = [tEntity];

    final tDefaultValue = <AccidentsDetailL2Entity>[];

    test(
        'should return List<AccidentsDetailEntity> and call box and get method one time each when getAccidentsDetails() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get(
              'L2.ACCIDENTS.${params.organizationId}.${params.location}',
              defaultValue: tDefaultValue))
          .thenReturn(
              tEntities.map(AccidentsDetailL2Model.fromEntity).toList());

      // Act
      final result = await dataSource.getAccidentsDetails(params);

      // Assert
      expect(result, tEntities);
      expect(result, isNot(isA<List<AccidentsDetailL2Model>>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get(
          'L2.ACCIDENTS.${params.organizationId}.${params.location}',
          defaultValue: tDefaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get(
          'L2.ACCIDENTS.${params.organizationId}.${params.location}',
          defaultValue: tDefaultValue)).thenReturn(tDefaultValue);

      // Act
      final result = await dataSource.getAccidentsDetails(params);

      // Assert
      expect(result, tDefaultValue);
      expect(result, isNot(isA<List<AccidentsDetailL2Model>>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get(
          'L2.ACCIDENTS.${params.organizationId}.${params.location}',
          defaultValue: tDefaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });
}
