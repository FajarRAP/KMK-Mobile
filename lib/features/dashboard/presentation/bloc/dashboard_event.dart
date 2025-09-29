part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

final class DashboardGetDefaultSummaryDashboard extends DashboardEvent {
  const DashboardGetDefaultSummaryDashboard({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
    required this.userAccess,
  });

  final String organizationId;
  final String startDate;
  final String endDate;
  final String periodCategory;
  final UserAccessEntity userAccess;

  @override
  List<Object> get props => [startDate, endDate, periodCategory];
}
