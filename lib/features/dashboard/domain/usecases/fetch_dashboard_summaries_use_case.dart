import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/summary_entity.dart';
import '../repositories/dashboard_repository.dart';

class FetchDashboardSummariesUseCase
    implements
        UseCase<List<SummaryEntity>, FetchDashboardSummariesUseCaseParams> {
  const FetchDashboardSummariesUseCase({required this.dashboardRepositories});

  final DashboardRepositories dashboardRepositories;
  @override
  Future<Either<Failure, List<SummaryEntity>>> call(
      FetchDashboardSummariesUseCaseParams params) async {
    return await dashboardRepositories.fetchDashboardSummaries(params);
  }
}

class FetchDashboardSummariesUseCaseParams {
  const FetchDashboardSummariesUseCaseParams({
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
  });

  final DateTime startDate;
  final DateTime endDate;
  final String periodCategory;
}
