import 'package:dartz/dartz.dart';
import 'package:kmk/core/params/params.dart';

import '../../../../core/error/failure.dart';
import '../entities/summary_dashboard_entity.dart';

abstract class DashboardRepository {
  Future<Either<Failure, SummaryDashboardEntity>> getSummaryDashboard(
    DashboardParams params,
    String? accessToken,
  );
  getAccessCredentials();
}
