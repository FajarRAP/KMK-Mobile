import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/params/params.dart';
import '../entities/summary_dashboard_entity.dart';
import '../repositories/dashboard_repository.dart';

class GetSummaryDashboardUseCase {
  final DashboardRepository dashboardRepository;

  GetSummaryDashboardUseCase({required this.dashboardRepository});

  Future<Either<Failure, SummaryDashboardEntity>> call(
    DashboardParams params,
    String? accessToken,
  ) async {
    return await dashboardRepository.getSummaryDashboard(params, accessToken);
  }
}
