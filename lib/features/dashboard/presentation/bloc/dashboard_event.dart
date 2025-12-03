part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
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
  List<Object> get props =>
      [organizationId, startDate, endDate, periodCategory];
}

class FetchDashboardSummariesMapEvent extends DashboardEvent {
  const FetchDashboardSummariesMapEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
  });

  final String organizationId;
  final String periodCategory;
  final DateTime startDate;
  final DateTime endDate;

  FetchDashboardSummariesMapEvent copyWith({
    String? organizationId,
    String? periodCategory,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchDashboardSummariesMapEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      periodCategory: periodCategory ?? this.periodCategory,
    );
  }

  @override
  List<Object> get props =>
      [organizationId, startDate, endDate, periodCategory];
}
