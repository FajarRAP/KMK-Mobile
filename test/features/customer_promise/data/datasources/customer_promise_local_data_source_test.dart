import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/customer_promise/data/datasources/customer_promise_local_data_source.dart';
import 'package:kmk/features/customer_promise/data/models/cost_defect_organization_detail_model.dart';
import 'package:kmk/features/customer_promise/data/models/cost_defect_organization_model.dart';
import 'package:kmk/features/customer_promise/data/models/costing_mi_score_model.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_category_model.dart';
import 'package:kmk/features/customer_promise/data/models/first_time_through_model.dart';
import 'package:kmk/features/customer_promise/data/models/quality_report_detail_model.dart';
import 'package:kmk/features/customer_promise/domain/entities/cost_defect_organization_detail_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/cost_defect_organization_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/costing_mi_score_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_category_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_detail_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_entity.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_cost_defect_by_organization_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_costing_mi_score_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_categories_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_use_case.dart';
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
    final params = FetchFirstTimeThroughUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    test(
        'should call box and put method one time each when cacheFirstTimeThrough() called',
        () async {
      // Arrange
      final entity = FirstTimeThroughModel.fromEntity(tFirstTimeThroughEntity);
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.put('L1.FTT.${params.organizationId}', entity))
          .thenAnswer((_) async {});

      // Act
      await dataSource.cacheFirstTimeThrough(params, tFirstTimeThroughEntity);

      // Assert
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.put('L1.FTT.${params.organizationId}', entity))
          .called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occur', () {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenThrow(Exception());

      // Act
      final call = dataSource.cacheFirstTimeThrough;

      // Assert
      expect(() => call(params, tFirstTimeThroughEntity),
          throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get first time through local data source', () {
    final params = FetchFirstTimeThroughUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    final defaultValue = FirstTimeThroughEntity.empty(params.organizationId);

    test(
        'should return FirstTimeThroughEntity and call box and get method one time each when getFirstTimeThrough() called',
        () async {
      // Arrange
      final tDefaultValue = FirstTimeThroughModel.fromEntity(defaultValue);
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.FTT.${params.organizationId}',
              defaultValue: tDefaultValue))
          .thenReturn(
              FirstTimeThroughModel.fromEntity(tFirstTimeThroughEntity));

      // Act
      final result = await dataSource.getFirstTimeThrough(params);

      // Assert
      expect(result, tFirstTimeThroughEntity);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.FTT.${params.organizationId}',
          defaultValue: tDefaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      final tDefaultValue = FirstTimeThroughModel.fromEntity(defaultValue);
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.FTT.${params.organizationId}',
          defaultValue: tDefaultValue)).thenReturn(tDefaultValue);

      // Act
      final result = await dataSource.getFirstTimeThrough(params);

      // Assert
      expect(result, defaultValue);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.FTT.${params.organizationId}',
          defaultValue: tDefaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('get first time through categories local data source', () {
    final params = FetchFirstTimeThroughCategoriesUseCaseParams(
      organizationId: 'K1',
      category: 'category',
      dataType: 'dataType',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    final tQualityReportDetailModel = QualityReportDetailModel.fromEntity(
        QualityReportDetailEntity.empty('report'));
    final defaultValue = <FirstTimeThroughCategoryEntity>[];
    final tFirstTimeThroughCategoriesModel = [
      FirstTimeThroughCategoryModel(
        report: tQualityReportDetailModel,
        details: [],
      ),
    ];

    test(
        'should return FirstTimeThroughEntity and call box and get method one time each when getFirstTimeThrough() called',
        () async {
      // Arrange

      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get(
          'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
          defaultValue:
              defaultValue)).thenReturn(tFirstTimeThroughCategoriesModel);

      // Act
      final result = await dataSource.getFirstTimeThroughCategory(params);

      // Assert
      expect(result,
          tFirstTimeThroughCategoriesModel.map((e) => e.toEntity()).toList());
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get(
          'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
          defaultValue: defaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get(
          'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
          defaultValue: defaultValue)).thenReturn(defaultValue);

      // Act
      final result = await dataSource.getFirstTimeThroughCategory(params);

      // Assert
      expect(result, defaultValue);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get(
          'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
          defaultValue: defaultValue)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('cache costing mi score local data source', () {
    final params = FetchCostingMiScoreUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    const tCostingMiScoreEntity = [
      CostingMiScoreEntity(
        month: 'month',
        indexName: 'indexName',
        weight: 'weight',
        score: 'score',
        finalScore: 'finalScore',
      )
    ];
    test(
        'should call box and put method one time each when cacheCostingMiScore() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.put(
          'L1.COSTING_MI_SCORE.${params.organizationId}',
          tCostingMiScoreEntity
              .map(CostingMiScoreModel.fromEntity)
              .toList())).thenAnswer((_) async {});

      // Act
      await dataSource.cacheCostingMiScore(params, tCostingMiScoreEntity);

      // Assert
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.put(
          'L1.COSTING_MI_SCORE.${params.organizationId}',
          tCostingMiScoreEntity
              .map(CostingMiScoreModel.fromEntity)
              .toList())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occur', () {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenThrow(Exception());

      // Act
      final call = dataSource.cacheCostingMiScore;

      // Assert
      expect(() => call(params, tCostingMiScoreEntity),
          throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get costing mi score local data source', () {
    final params = FetchCostingMiScoreUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    const tCostingMiScoreEntity = [
      CostingMiScoreEntity(
        month: 'month',
        indexName: 'indexName',
        weight: 'weight',
        score: 'score',
        finalScore: 'finalScore',
      )
    ];
    final tCostingMiScoreModel = [
      CostingMiScoreModel(
        month: 'month',
        indexName: 'indexName',
        weight: 'weight',
        score: 'score',
        finalScore: 'finalScore',
      )
    ];

    test(
        'should return List<CostingMiScoreEntity> and call box and get method one time each when getCostingMiScore() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.COSTING_MI_SCORE.${params.organizationId}',
              defaultValue: <CostingMiScoreEntity>[]))
          .thenReturn(tCostingMiScoreModel);

      // Act
      final result = await dataSource.getCostingMiScore(params);

      // Assert
      expect(result, tCostingMiScoreEntity);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.COSTING_MI_SCORE.${params.organizationId}',
          defaultValue: <CostingMiScoreEntity>[])).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.COSTING_MI_SCORE.${params.organizationId}',
              defaultValue: <CostingMiScoreEntity>[]))
          .thenReturn(<CostingMiScoreEntity>[]);

      // Act
      final result = await dataSource.getCostingMiScore(params);

      // Assert
      expect(result, <CostingMiScoreEntity>[]);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.COSTING_MI_SCORE.${params.organizationId}',
          defaultValue: <CostingMiScoreEntity>[])).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('cache cost defect by organization local data source', () {
    final params = FetchCostDefectByOrganizationUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    const tCostDefectOrganizationEntities = [
      CostDefectOrganizationEntity(
        actual: 'actual',
        copq: 'copq',
        rate: 'rate',
        target: 'target',
        type: 'type',
        details: [
          CostDefectOrganizationDetailEntity(
            type: 'type',
            concp: 'concp',
            pairs: 'pairs',
          ),
        ],
      ),
    ];

    test(
        'should call box and put method one time each when cacheCostDefectByOrganization() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.put(
          'L1.COST_DEFECT.${params.organizationId}',
          tCostDefectOrganizationEntities
              .map(CostDefectOrganizationModel.fromEntity)
              .toList())).thenAnswer((_) async {});

      // Act
      await dataSource.cacheCostDefectByOrganization(
          params, tCostDefectOrganizationEntities);

      // Assert
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.put(
          'L1.COST_DEFECT.${params.organizationId}',
          tCostDefectOrganizationEntities
              .map(CostDefectOrganizationModel.fromEntity)
              .toList())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occur', () {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenThrow(Exception());

      // Act
      final call = dataSource.cacheCostDefectByOrganization;

      // Assert
      expect(() => call(params, tCostDefectOrganizationEntities),
          throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyZeroInteractions(mockBox);
    });
  });

  group('get cost defect by organization local data source', () {
    final params = FetchCostDefectByOrganizationUseCaseParams(
      organizationId: 'K1',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
    );
    const tCostDefectEntity = [
      CostDefectOrganizationEntity(
        actual: 'actual',
        copq: 'copq',
        rate: 'rate',
        target: 'target',
        type: 'type',
        details: [
          CostDefectOrganizationDetailEntity(
            type: 'type',
            concp: 'concp',
            pairs: 'pairs',
          ),
        ],
      )
    ];
    final tCostDefectModel = [
      CostDefectOrganizationModel(
        actual: 'actual',
        copq: 'copq',
        rate: 'rate',
        target: 'target',
        type: 'type',
        details: [
          CostDefectOrganizationDetailModel(
            type: 'type',
            concp: 'concp',
            pairs: 'pairs',
          ),
        ],
      )
    ];

    test(
        'should return List<CostDefectOrganizationEntity> and call box and get method one time each when getCostDefectByOrganization() called',
        () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.COST_DEFECT.${params.organizationId}',
              defaultValue: <CostDefectOrganizationEntity>[]))
          .thenReturn(tCostDefectModel);

      // Act
      final result = await dataSource.getCostDefectByOrganization(params);

      // Assert
      expect(result, tCostDefectEntity);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.COST_DEFECT.${params.organizationId}',
          defaultValue: <CostDefectOrganizationEntity>[])).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should return default value when not found', () async {
      // Arrange
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockBox.get('L1.COST_DEFECT.${params.organizationId}',
              defaultValue: <CostDefectOrganizationEntity>[]))
          .thenReturn(<CostDefectOrganizationEntity>[]);

      // Act
      final result = await dataSource.getCostDefectByOrganization(params);

      // Assert
      expect(result, <CostDefectOrganizationEntity>[]);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockBox.get('L1.COST_DEFECT.${params.organizationId}',
          defaultValue: <CostDefectOrganizationEntity>[])).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });
}
