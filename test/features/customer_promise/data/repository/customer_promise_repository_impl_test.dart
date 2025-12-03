import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/error/failure.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/core/services/network_info_service.dart';
import 'package:kmk/features/customer_promise/data/datasources/customer_promise_local_data_source.dart';
import 'package:kmk/features/customer_promise/data/datasources/customer_promise_remote_data_source.dart';
import 'package:kmk/features/customer_promise/data/repository/customer_promise_repository_impl.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_category_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/first_time_through_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_detail_entity.dart';
import 'package:kmk/features/customer_promise/domain/entities/quality_report_entity.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_categories_use_case.dart';
import 'package:kmk/features/customer_promise/domain/usecases/fetch_first_time_through_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockCustomerPromiseRemoteDataSourceImpl extends Mock
    implements CustomerPromiseRemoteDataSource {}

class MockCustomerPromiseLocalDataSourceImpl extends Mock
    implements CustomerPromiseLocalDataSource {}

class MockNetworkInfoImpl extends Mock implements NetworkInfoService {}

void main() {
  late MockCustomerPromiseRemoteDataSourceImpl mockRemoteDataSource;
  late MockCustomerPromiseLocalDataSourceImpl mockLocalDataSource;
  late MockNetworkInfoImpl mockNetworkInfo;
  late CustomerPromiseRepositoryImpl repository;

  setUp(() {
    mockRemoteDataSource = MockCustomerPromiseRemoteDataSourceImpl();
    mockLocalDataSource = MockCustomerPromiseLocalDataSourceImpl();
    mockNetworkInfo = MockNetworkInfoImpl();
    repository = CustomerPromiseRepositoryImpl(
      customerPromiseLocalDataSource: mockLocalDataSource,
      customerPromiseRemoteDataSource: mockRemoteDataSource,
      networkInfoService: mockNetworkInfo,
    );
  });
  group('fetch first time through repository', () {
    group('when has internet connection', () {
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
      final params = FetchFirstTimeThroughUseCaseParams(
        organizationId: 'K1',
        startDate: DateTime.parse('2023-01-01'),
        endDate: DateTime.parse('2023-01-31'),
      );

      setUp(() {
        when(() => mockNetworkInfo.hasConnection).thenAnswer((_) async => true);
      });

      test('should return FirstTimeThroughEntity when successful', () async {
        // Arrange
        when(() => mockRemoteDataSource.fetchFirstTimeThrough(params))
            .thenAnswer((_) async => tFirstTimeThroughEntity);
        when(() => mockLocalDataSource.cacheFirstTimeThrough(
            params, tFirstTimeThroughEntity)).thenAnswer((_) async => {});

        // Act
        final result = await repository.fetchFirstTimeThrough(params);

        // Assert
        expect(result, const Right(tFirstTimeThroughEntity));
        verify(() => mockLocalDataSource.cacheFirstTimeThrough(
            params, tFirstTimeThroughEntity));
        verifyNoMoreInteractions(mockLocalDataSource);
      });

      test('should return ServerFailure when a ServerException is thrown',
          () async {
        // Arrange
        when(() => mockRemoteDataSource.fetchFirstTimeThrough(params))
            .thenThrow(const ServerException());

        // Act
        final result = await repository.fetchFirstTimeThrough(params);

        // Assert
        expect(result.isLeft(), isTrue);
        expect(result.fold((l) => l, (r) => null), isA<ServerFailure>());
      });

      test('should return Failure when an InternalException is thrown',
          () async {
        // Arrange
        when(() => mockRemoteDataSource.fetchFirstTimeThrough(params))
            .thenThrow(const InternalException());

        // Act
        final result = await repository.fetchFirstTimeThrough(params);

        // Assert
        expect(result.isLeft(), isTrue);
        expect(result.fold((l) => l, (r) => null), isA<Failure>());
      });
    });
  });

  group('fetch first time through category repository', () {
    group('when has internet connection', () {
      const tQualityReportDetail = QualityReportDetailEntity(
        name: 'name',
        rate: 'rate',
        result: 0,
        plan: 0,
      );
      const tFirstTimeThroughCategoryEntity = FirstTimeThroughCategoryEntity(
        report: tQualityReportDetail,
        details: [],
      );
      const tListFirstTimeThroughCategoryEntity = [
        tFirstTimeThroughCategoryEntity
      ];
      final params = FetchFirstTimeThroughCategoriesUseCaseParams(
        organizationId: 'org123',
        startDate: DateTime.parse('2023-01-01'),
        endDate: DateTime.parse('2023-01-31'),
        category: 'category',
        dataType: 'dataType',
      );

      setUp(() {
        when(() => mockNetworkInfo.hasConnection).thenAnswer((_) async => true);
      });

      test('should return List<FirstTimeThroughCategoryEntity> when successful',
          () async {
        // Arrange
        when(() => mockRemoteDataSource.fetchFirstTimeThroughCategories(params))
            .thenAnswer((_) async => tListFirstTimeThroughCategoryEntity);
        when(() => mockLocalDataSource.cacheFirstTimeThroughCategory(
                params, tListFirstTimeThroughCategoryEntity))
            .thenAnswer((_) async => {});

        // Act
        final result = await repository.fetchFirstTimeThroughCategories(params);

        // Assert
        expect(result, const Right(tListFirstTimeThroughCategoryEntity));
      });

      test('should return ServerFailure when a ServerException is thrown',
          () async {
        // Arrange
        when(() => mockRemoteDataSource.fetchFirstTimeThroughCategories(params))
            .thenThrow(const ServerException());

        // Act
        final result = await repository.fetchFirstTimeThroughCategories(params);

        // Assert
        expect(result.isLeft(), isTrue);
        expect(result.fold((l) => l, (r) => null), isA<ServerFailure>());
      });

      test('should return Failure when an InternalException is thrown',
          () async {
        // Arrange
        when(() => mockRemoteDataSource.fetchFirstTimeThroughCategories(params))
            .thenThrow(const InternalException());

        // Act
        final result = await repository.fetchFirstTimeThroughCategories(params);

        // Assert
        expect(result.isLeft(), isTrue);
        expect(result.fold((l) => l, (r) => null), isA<Failure>());
      });
    });
  });
}
