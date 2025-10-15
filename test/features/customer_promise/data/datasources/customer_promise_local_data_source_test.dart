import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/customer_promise/data/datasources/customer_promise_local_data_source.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_entity.dart';
import 'package:mocktail/mocktail.dart';

class MockHiveInterface extends Mock implements HiveInterface {}

class MockBox<T> extends Mock implements Box<T> {}

void main() {
  late MockHiveInterface mockHive;
  late CustomerPromiseLocalDataSourceImpl dataSource;
  late MockBox mockBox;

  const tQualityReport = QualityReportEntity(
    rate: 'rate',
    result: 0,
    plan: 0,
    details: [],
  );

  const tFirstTimeThroughEntity = FirstTimeThroughEntity(
    organizationId: 'K1',
    firstTimeThrough: tQualityReport,
    bottom: tQualityReport,
  );

  setUp(() {
    mockBox = MockBox();
    mockHive = MockHiveInterface();
    dataSource = CustomerPromiseLocalDataSourceImpl(hive: mockHive);
  });

  group('cache first time through local data source', () {
    test(
        'should call box and put method one time each when cacheFirstTimeThrough() called',
        () async {
      // Arrange
      final entity = FirstTimeThroughModel.fromEntity(tFirstTimeThroughEntity);
      when(() => mockHive.box(HiveBox.customerPromiseBox)).thenReturn(mockBox);
      when(() => mockBox.put('L1.FTT', entity)).thenAnswer((_) async {});

      // Act
      await dataSource.cacheFirstTimeThrough('K1', tFirstTimeThroughEntity);

      // Assert
      verify(() => mockHive.box(HiveBox.customerPromiseBox)).called(1);
      verify(() => mockBox.put('L1.FTT', entity)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occur', () {
      // Arrange
      when(() => mockHive.box(HiveBox.customerPromiseBox))
          .thenThrow(Exception());

      // Act
      final call = dataSource.cacheFirstTimeThrough;

      // Assert
      expect(() => call('K1', tFirstTimeThroughEntity),
          throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.customerPromiseBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get first time through local data source', () {
    final defaultValue = FirstTimeThroughEntity.empty('K1');

    test(
        'should return FirstTimeThroughEntity and call box and get method one time each when getFirstTimeThrough() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.customerPromiseBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.FTT', defaultValue: defaultValue))
          .thenReturn(tFirstTimeThroughEntity);

      // Act
      final result = await dataSource.getFirstTimeThrough('K1');

      // Assert
      expect(result, tFirstTimeThroughEntity);
      verify(() => mockHive.box(HiveBox.customerPromiseBox)).called(1);
      verify(() => mockBox.get('L1.FTT', defaultValue: defaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      when(() => mockHive.box(HiveBox.customerPromiseBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.FTT', defaultValue: defaultValue))
          .thenReturn(defaultValue);

      // Act
      final result = await dataSource.getFirstTimeThrough('K1');

      // Assert
      expect(result, defaultValue);
      verify(() => mockHive.box(HiveBox.customerPromiseBox)).called(1);
      verify(() => mockBox.get('L1.FTT', defaultValue: defaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });
}
