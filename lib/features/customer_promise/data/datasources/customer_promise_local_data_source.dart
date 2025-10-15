import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../models/first_time_through_model.dart';

abstract interface class CustomerPromiseLocalDataSource {
  Future<void> cacheFirstTimeThrough(
      String organizationId, FirstTimeThroughEntity entity);
  Future<FirstTimeThroughEntity> getFirstTimeThrough(String organizationId);
}

class CustomerPromiseLocalDataSourceImpl
    implements CustomerPromiseLocalDataSource {
  const CustomerPromiseLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheFirstTimeThrough(
      String organizationId, FirstTimeThroughEntity entity) async {
    try {
      final box = hive.box(HiveBox.customerPromiseBox);
      await box.put(
        'L1.FTT.$organizationId',
        FirstTimeThroughModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<FirstTimeThroughEntity> getFirstTimeThrough(
      String organizationId) async {
    try {
      final box = hive.box(HiveBox.customerPromiseBox);
      return box.get(
        'L1.FTT.$organizationId',
        defaultValue: FirstTimeThroughEntity.empty(organizationId),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
