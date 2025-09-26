part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

final class DashboardGetDefaultSummaryDashboard extends DashboardEvent {
  final String startDate;
  final String endDate;
  final String periodCategory;
  final UserEntity userAccessEntity;

  const DashboardGetDefaultSummaryDashboard({
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
    required this.userAccessEntity,
  });

  @override
  List<Object> get props => [startDate, endDate, periodCategory];
}
