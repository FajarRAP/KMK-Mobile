import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/summary_entity.dart';
import '../repositories/dashboard_repository.dart';
import 'fetch_dashboard_summaries_use_case.dart';

class FetchDashboardSummariesMapUseCase
    implements
        UseCase<Map<String, SummaryEntity>,
            FetchDashboardSummariesUseCaseParams> {
  const FetchDashboardSummariesMapUseCase({required this.dashboardRepository});

  final DashboardRepository dashboardRepository;

  @override
  Future<Either<Failure, Map<String, SummaryEntity>>> call(
      FetchDashboardSummariesUseCaseParams params) async {
    return await dashboardRepository.fetchDashboardSummariesMap(params);
  }
}
