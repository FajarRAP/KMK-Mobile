import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/core/data/datasources/local/target_local_data_source.dart';
import 'package:kmk/core/data/models/target_model.dart';
import 'package:kmk/core/domain/entities/target_entity.dart';
import 'package:kmk/core/domain/usecases/fetch_targets_use_case.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:mocktail/mocktail.dart';

class MockHive extends Mock implements HiveInterface {}

class MockBox<T> extends Mock implements Box<T> {}

void main() {
  late MockHive mockHive;
  late MockBox mockBox;
  late TargetLocalDataSourceImpl dataSource;

  setUp(() {
    mockHive = MockHive();
    mockBox = MockBox();
    dataSource = TargetLocalDataSourceImpl(hive: mockHive);
  });

  group('cache targets local data source test', () {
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
      endDate: DateTime.now(),
    );

    test(
        'should call box and put method one time each when cacheTargets() called',
        () async {
      // arrange
      when(() => mockHive.box(HiveBox.targetBox)).thenReturn(mockBox);
      when(() => mockBox.put('TARGET.${params.organizationId}',
              tTargets.map(TargetModel.fromEntity).toList()))
          .thenAnswer((_) async {});

      // act
      await dataSource.cacheTargets(params, tTargets);

      // assert
      verify(() => mockHive.box(HiveBox.targetBox)).called(1);
      verify(() => mockBox.put('TARGET.${params.organizationId}',
          tTargets.map(TargetModel.fromEntity).toList())).called(1);
      verifyNoMoreInteractions(mockBox);
      verifyNoMoreInteractions(mockHive);
    });

    test('should throw CacheException when unexpected error occur', () async {
      // arrange
      when(() => mockHive.box(HiveBox.targetBox)).thenThrow(Exception());

      // act
      final future = dataSource.cacheTargets(params, tTargets);

      // assert
      await expectLater(future, throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.targetBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get targets local data source', () {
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
      endDate: DateTime.now(),
    );

    test('should return List<TargetEntity> when cache successful', () async {
      // arrange
      when(() => mockHive.box(HiveBox.targetBox)).thenReturn(mockBox);
      when(() => mockBox.get('TARGET.${params.organizationId}',
              defaultValue: <TargetModel>[]))
          .thenReturn(tTargets.map(TargetModel.fromEntity).toList());

      // act
      final result = await dataSource.getTargets(params);

      // assert
      expect(result, tTargets);
      verify(() => mockHive.box(HiveBox.targetBox)).called(1);
      verify(() => mockBox.get('TARGET.${params.organizationId}',
          defaultValue: <TargetModel>[])).called(1);
      verifyNoMoreInteractions(mockBox);
      verifyNoMoreInteractions(mockHive);
    });

    test('should throw CacheException when unexpected error occur', () async {
      // arrange
      when(() => mockHive.box(HiveBox.targetBox)).thenThrow(Exception());

      // act
      final future = dataSource.getTargets(params);

      // assert
      await expectLater(future, throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.targetBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });
}
