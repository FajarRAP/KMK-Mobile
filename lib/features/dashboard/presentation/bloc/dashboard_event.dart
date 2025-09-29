part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

final class DashboardGetDefaultSummaryDashboard extends DashboardEvent {
  const DashboardGetDefaultSummaryDashboard({
    required this.startDate,
    required this.endDate,
    required this.userAccess,
  });

  final String startDate;
  final String endDate;
  final UserAccessEntity userAccess;

  @override
  List<Object> get props => [startDate, endDate, userAccess];
}
