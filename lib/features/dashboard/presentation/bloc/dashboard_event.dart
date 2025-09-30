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

class FetchDashboardSummariesEvent extends DashboardEvent {
  const FetchDashboardSummariesEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
  });

  final String organizationId;
  final String periodCategory;
  final DateTime startDate;
  final DateTime endDate;

  FetchDashboardSummariesEvent copyWith({
    String? organizationId,
    String? periodCategory,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchDashboardSummariesEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      periodCategory: periodCategory ?? this.periodCategory,
    );
  }

  @override
  List<Object> get props => [startDate, endDate, periodCategory];
}
