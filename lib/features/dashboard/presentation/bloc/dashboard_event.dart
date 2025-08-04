part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

final class DashboardGetDefaultSummaryDashboard extends DashboardEvent {
  final DashboardParams params;

  const DashboardGetDefaultSummaryDashboard({required this.params});

  @override
  List<Object> get props => [params];
}
