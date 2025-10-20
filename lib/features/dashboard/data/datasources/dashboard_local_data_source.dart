import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/usecases/fetch_dashboard_summaries_use_case.dart';
import '../models/summary_model.dart';

abstract interface class DashboardLocalDataSource {
  Future<void> cacheDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params, List<SummaryEntity> entites);
  Future<List<SummaryEntity>> fetchDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params);
  Future<void> cacheDashboardSummariesMap(
      FetchDashboardSummariesUseCaseParams params,
      Map<String, SummaryEntity> entities);
  Future<Map<String, SummaryEntity>> fetchDashboardSummariesMap(
      FetchDashboardSummariesUseCaseParams params);
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  const DashboardLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params,
      List<SummaryEntity> entites) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'DASHBOARD',
        entites.map(SummaryModel.fromEntity).toList(),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<SummaryEntity>> fetchDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'DASHBOARD',
        defaultValue: <SummaryEntity>[],
      );

      return List<SummaryModel>.from(result).map((e) => e.toEntity()).toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheDashboardSummariesMap(
      FetchDashboardSummariesUseCaseParams params,
      Map<String, SummaryEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'DASHBOARD_MAP',
        entities
            .map((key, value) => MapEntry(key, SummaryModel.fromEntity(value))),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<Map<String, SummaryEntity>> fetchDashboardSummariesMap(
      FetchDashboardSummariesUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'DASHBOARD_MAP',
        defaultValue: <String, SummaryModel>{},
      );

      return Map<String, SummaryModel>.from(result)
          .map((key, value) => MapEntry(key, value.toEntity()));
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
