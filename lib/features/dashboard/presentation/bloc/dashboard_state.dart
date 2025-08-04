part of 'dashboard_bloc.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

final class DashboardInitial extends DashboardState {}

final class DashboardGetSummaryDashboardLoading extends DashboardState {}

final class DashboardGetSummaryDashboardFailure extends DashboardState {
  final String errorMessage;

  const DashboardGetSummaryDashboardFailure({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}

final class DashboardGetSummaryDashboardSuccess extends DashboardState {
  final SummaryDashboardEntity summaryDashboardEntity;
  final AccessCredentialsEntity accessCredentialsEntity;

  const DashboardGetSummaryDashboardSuccess({
    required this.summaryDashboardEntity,
    required this.accessCredentialsEntity,
  });

  @override
  List<Object> get props => [summaryDashboardEntity, accessCredentialsEntity];
}

final class DashboardGetAccessCredentialsFailure extends DashboardState {
  final String errorMessage;

  const DashboardGetAccessCredentialsFailure({required this.errorMessage});
}

final class DashboardGetAccessCredentialsSuccess extends DashboardState {
  final AccessCredentialsEntity data;

  const DashboardGetAccessCredentialsSuccess({required this.data});
}
