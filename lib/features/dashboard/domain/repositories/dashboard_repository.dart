import 'package:dartz/dartz.dart';
import 'package:kmk/features/dashboard/domain/entities/treshold_entity.dart';

import '../../../../core/error/failure.dart';
import '../entities/summary_dashboard_entity.dart';

abstract class DashboardRepository {
  Future<Either<Failure, SummaryDashboardEntity>> getSummaryDashboard(
    String accessToken,
    String startDate,
    String endDate,
    String periodCategory,
  );
  Future<Either<Failure, List<TresholdEntity>>> getTresholdSettings(
    String accessToken,
    String orgId,
    String startDate,
    String endDate,
  );
}
