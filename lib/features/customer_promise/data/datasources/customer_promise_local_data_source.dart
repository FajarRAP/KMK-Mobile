import 'package:hive_ce/hive.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../../domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../domain/usecases/fetch_first_time_through_use_case.dart';
import '../models/first_time_through_category_model.dart';
import '../models/first_time_through_model.dart';

abstract interface class CustomerPromiseLocalDataSource {
  Future<void> cacheFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params, FirstTimeThroughEntity entity);
  Future<FirstTimeThroughEntity> getFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<void> cacheFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params,
      List<FirstTimeThroughCategoryEntity> entities);
  Future<List<FirstTimeThroughCategoryEntity>> getFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params);
}

class CustomerPromiseLocalDataSourceImpl
    implements CustomerPromiseLocalDataSource {
  const CustomerPromiseLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> cacheFirstTimeThrough(FetchFirstTimeThroughUseCaseParams params,
      FirstTimeThroughEntity entity) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L1.FTT.${params.organizationId}',
        FirstTimeThroughModel.fromEntity(entity),
      );
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<FirstTimeThroughEntity> getFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L1.FTT.${params.organizationId}',
        defaultValue: FirstTimeThroughEntity.empty(params.organizationId),
      );

      return (result as FirstTimeThroughModel).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> cacheFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params,
      List<FirstTimeThroughCategoryEntity> entities) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      await box.put(
        'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
        entities
            .map((e) => FirstTimeThroughCategoryModel.fromEntity(e))
            .toList(),
      );
    } catch (e) {
      
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<List<FirstTimeThroughCategoryEntity>> getFirstTimeThroughCategory(
      FetchFirstTimeThroughCategoriesUseCaseParams params) async {
    try {
      final box = hive.box(HiveBox.dataBox);
      final result = box.get(
        'L2.FTT.${params.organizationId}.${params.dataType}.${params.category}',
        defaultValue: <FirstTimeThroughEntity>[],
      );

      return List<FirstTimeThroughCategoryModel>.from(result)
          .map((e) => e.toEntity())
          .toList();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
