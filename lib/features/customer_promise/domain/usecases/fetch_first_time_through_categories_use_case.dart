import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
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

class FetchFirstTimeThroughCategoriesUseCaseParams {
  final String organizationId;
  final String category;
  final String dataType;
  final DateTime startDate;
  final DateTime endDate;

  const FetchFirstTimeThroughCategoriesUseCaseParams({
    required this.organizationId,
    required this.category,
    required this.dataType,
    required this.startDate,
    required this.endDate,
  });
}
