part of 'dashboard_bloc.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

final class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class FetchDashboardSummaries extends DashboardState {
  const FetchDashboardSummaries();
}

class FetchDashboardSummariesLoading extends FetchDashboardSummaries {
  const FetchDashboardSummariesLoading();
}

class FetchDashboardSummariesLoaded extends FetchDashboardSummaries {
  const FetchDashboardSummariesLoaded({
    required this.summaries,
    required this.thresholds,
  });

  final List<SummaryEntity> summaries;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [summaries];
}

class FetchDashboardSummariesMapLoaded extends FetchDashboardSummaries {
  const FetchDashboardSummariesMapLoaded({
    required this.summaries,
    required this.thresholds,
  });

  final Map<String, SummaryEntity> summaries;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [summaries];
}

class FetchDashboardSummariesError extends FetchDashboardSummaries {
  const FetchDashboardSummariesError({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
