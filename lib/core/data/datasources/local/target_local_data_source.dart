import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../../configs/constants/hive_box.dart';

import '../../../domain/entities/target_entity.dart';
import '../../../domain/usecases/fetch_targets_use_case.dart';
import '../../../mixins/local_data_source_mixin.dart';
import '../../models/target_model.dart';

abstract interface class TargetLocalDataSource {
  Future<void> cacheTargets(
      FetchTargetsUseCaseParams params, List<TargetEntity> entities);
  Future<List<TargetEntity>> getTargets(FetchTargetsUseCaseParams params);
}

class TargetLocalDataSourceImpl
    with LocalDataSourceMixin
    implements TargetLocalDataSource {
  const TargetLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheTargets(
      FetchTargetsUseCaseParams params, List<TargetEntity> entities) async {
    return await handleLocalDataSourceCall<void>(() async {
      final box = hive.box(HiveBox.targetBox);
      await box.put('TARGET.${params.organizationId}',
          entities.map(TargetModel.fromEntity).toList());
    });
  }

  @override
  Future<List<TargetEntity>> getTargets(
      FetchTargetsUseCaseParams params) async {
    return await handleLocalDataSourceCall<List<TargetEntity>>(() async {
      final box = hive.box(HiveBox.targetBox);
      final result = box.get('TARGET.${params.organizationId}',
          defaultValue: <TargetModel>[]);

      return List<TargetModel>.from(result).map((e) => e.toEntity()).toList();
    });
  }
}
