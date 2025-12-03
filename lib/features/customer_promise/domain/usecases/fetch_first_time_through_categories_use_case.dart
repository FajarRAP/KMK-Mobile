import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/first_time_through_category_entity.dart';
import '../repositories/customer_promise_repository.dart';

class FetchFirstTimeThroughCategoriesUseCase
    implements
        UseCase<List<FirstTimeThroughCategoryEntity>,
            FetchFirstTimeThroughCategoriesUseCaseParams> {
  FetchFirstTimeThroughCategoriesUseCase({required this.repository});

  final CustomerPromiseRepository repository;

  @override
  Future<Either<Failure, List<FirstTimeThroughCategoryEntity>>> call(
      FetchFirstTimeThroughCategoriesUseCaseParams params) async {
    return await repository.fetchFirstTimeThroughCategories(params);
  }
}

class FetchFirstTimeThroughCategoriesUseCaseParams extends BaseParams {
  const FetchFirstTimeThroughCategoriesUseCaseParams({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.dataType,
    required this.category,
  });

  final String category;
  final String dataType;
}
