import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../../configs/constants/hive_box.dart';
import '../../../domain/entities/threshold_entity.dart';
import '../../../domain/usecases/get_threshold_by_category_use_case.dart';
import '../../../exceptions/exceptions.dart';
import '../../models/threshold_model.dart';

abstract interface class ThresholdLocalDataSource {
  Future<void> cacheThreshold(String? boxKey, List<ThresholdEntity> thresholds);
  Future<List<ThresholdEntity>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params);
}

class ThresholdLocalDataSourceImpl implements ThresholdLocalDataSource {
  const ThresholdLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheThreshold(
      String? boxKey, List<ThresholdEntity> thresholds) async {
    try {
      final box = hive.box(HiveBox.thresholdBox);
      await box.put(boxKey, thresholds.map(ThresholdModel.fromEntity).toList());
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<ThresholdEntity>> getThresholdByCategory(
      GetThresholdByCategoryUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.thresholdBox);
      final result = box.get(params.boxKey, defaultValue: <ThresholdEntity>[]);

      return List<ThresholdModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
