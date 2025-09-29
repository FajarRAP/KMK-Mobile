import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/first_time_through_category_entity.dart';
import '../entities/first_time_through_entity.dart';
import '../entities/sustainability_detail_entity.dart';
import '../entities/sustainability_entity.dart';
import '../usecases/fetch_first_time_through_categories_use_case.dart';
import '../usecases/fetch_first_time_through_use_case.dart';
import '../usecases/fetch_sustainability_detail_use_case.dart';
import '../usecases/fetch_sustainability_use_case.dart';

abstract class CustomerPromiseRepository {
  Future<Either<Failure, FirstTimeThroughEntity>> fetchFirstTimeThrough(
      FetchFirstTimeThroughUseCaseParams params);
  Future<Either<Failure, List<FirstTimeThroughCategoryEntity>>>
      fetchFirstTimeThroughCategories(
          FetchFirstTimeThroughCategoriesUseCaseParams params);
  Future<Either<Failure, SustainabilityEntity>> fetchSustainability(
      FetchSustainabilityUseCaseParams params);
  Future<Either<Failure, List<SustainabilityDetailEntity>>>
      fetchSustainabilityDetails(FetchSustainabilityDetailUseCaseParams params);
}
