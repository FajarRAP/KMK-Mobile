import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/summary_entity.dart';
import '../repositories/dashboard_repository.dart';

class FetchDashboardSummariesMapUseCase
    implements
        UseCase<Map<String, SummaryEntity>,
            FetchDashboardSummariesMapUseCaseParams> {
  const FetchDashboardSummariesMapUseCase({required this.dashboardRepository});

  final DashboardRepository dashboardRepository;

  @override
  Future<Either<Failure, Map<String, SummaryEntity>>> call(
      FetchDashboardSummariesMapUseCaseParams params) async {
    return await dashboardRepository.fetchDashboardSummariesMap(params);
  }
}

class FetchDashboardSummariesMapUseCaseParams {
  const FetchDashboardSummariesMapUseCaseParams({
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
  });

  final DateTime startDate;
  final DateTime endDate;
  final String periodCategory;
}
