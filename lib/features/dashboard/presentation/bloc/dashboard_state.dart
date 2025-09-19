part of 'dashboard_bloc.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

final class DashboardInitial extends DashboardState {}

final class DashboardGetSummaryDashboardLoading extends DashboardState {}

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
  final AccessCredentialsEntity accessCredentials;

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
