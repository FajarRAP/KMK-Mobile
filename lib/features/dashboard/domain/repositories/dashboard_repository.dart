import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/summary_entity.dart';
import '../usecases/fetch_dashboard_summaries_use_case.dart';

abstract class DashboardRepository {
  Future<Either<Failure, List<SummaryEntity>>> fetchDashboardSummaries(
      FetchDashboardSummariesUseCaseParams params);
  Future<Either<Failure, Map<String, SummaryEntity>>>
      fetchDashboardSummariesMap(FetchDashboardSummariesUseCaseParams params);
}
