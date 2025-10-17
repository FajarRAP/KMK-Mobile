import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import '../../domain/usecases/fetch_near_miss_use_case.dart';
import '../models/near_miss_by_org/near_miss_model.dart';

abstract interface class HealthSafetyLocalDataSource {
  Future<void> cacheNearMiss(
      FetchNearMissUseCaseParams params, NearMissEntity entity);
  Future<NearMissEntity> getNearMiss(FetchNearMissUseCaseParams params);
}

class HealthSafetyLocalDataSourceImpl implements HealthSafetyLocalDataSource {
  const HealthSafetyLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheNearMiss(
      FetchNearMissUseCaseParams params, NearMissEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.NEARMISS.${params.organizationId}',
        NearMissModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<NearMissEntity> getNearMiss(FetchNearMissUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.NEARMISS.${params.organizationId}',
        defaultValue: NearMissEntity.empty(params.organizationId),
      );

      return (result as NearMissModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
