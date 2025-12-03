import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/summary_entity.dart';
import '../../domain/usecases/fetch_dashboard_summaries_map_use_case.dart';
import '../models/summary_model.dart';

abstract interface class DashboardLocalDataSource {
  Future<void> cacheDashboardSummariesMap(
      FetchDashboardSummariesMapUseCaseParams params,
      Map<String, SummaryEntity> entities);
  Future<Map<String, SummaryEntity>> fetchDashboardSummariesMap(
      FetchDashboardSummariesMapUseCaseParams params);
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  const DashboardLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheDashboardSummariesMap(
      FetchDashboardSummariesMapUseCaseParams params,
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
      FetchDashboardSummariesMapUseCaseParams params) async {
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
