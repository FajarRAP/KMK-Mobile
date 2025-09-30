part of 'dashboard_bloc.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

final class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

final class DashboardGetSummaryDashboardLoading extends DashboardState {
  const DashboardGetSummaryDashboardLoading();
}

final class DashboardGetSummaryDashboardFailure extends DashboardState {
  final ErrorType type;
  final String errorMessage;

  const DashboardGetSummaryDashboardFailure({
    required this.type,
    required this.errorMessage,
  });

  @override
  List<Object> get props => [errorMessage];
}

final class DashboardGetSummaryDashboardSuccess extends DashboardState {
  // final SummaryDashboardEntity summaryDashboardEntity;
  final CalculatedDashboardEntity calculatedDashboard;
  final UserAccessEntity accessCredentials;

  const DashboardGetSummaryDashboardSuccess({
    // required this.summaryDashboardEntity,
    required this.calculatedDashboard,
    required this.accessCredentials,
  });

  @override
  List<Object> get props => [
        /* summaryDashboardEntity, accessCredentialsEntity */ calculatedDashboard,
        accessCredentials,
      ];
}

final class DashboardGetAccessCredentialsFailure extends DashboardState {
  final String errorMessage;

  const DashboardGetAccessCredentialsFailure({required this.errorMessage});
}

class FetchDashboardSummariesLoading extends DashboardState {
  const FetchDashboardSummariesLoading();
}

class FetchDashboardSummariesLoaded extends DashboardState {
  const FetchDashboardSummariesLoaded({
    required this.summaries,
    required this.thresholds,
  });

  final List<SummaryEntity> summaries;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [summaries];
}

class FetchDashboardSummariesError extends DashboardState {
  final Failure failure;

  const FetchDashboardSummariesError({required this.failure});

  @override
  List<Object> get props => [failure];
}
