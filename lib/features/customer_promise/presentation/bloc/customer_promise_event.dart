part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseEvent extends Equatable {
  const CustomerPromiseEvent();

  @override
  List<Object> get props => [];
}

final class FetchFirstTimeThroughEvent extends CustomerPromiseEvent {
  const FetchFirstTimeThroughEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  FetchFirstTimeThroughEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchFirstTimeThroughEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

final class FetchFirstTimeThroughCategoryEvent extends CustomerPromiseEvent {
  const FetchFirstTimeThroughCategoryEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.category,
    required this.dataType,
  });

  FetchFirstTimeThroughCategoryEvent copyWith({
    String? organizationId,
    String? category,
    String? dataType,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchFirstTimeThroughCategoryEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      category: category ?? this.category,
      dataType: dataType ?? this.dataType,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
  final String category;
  final String dataType;
}

final class FetchSustainabilityEvent extends CustomerPromiseEvent {
  const FetchSustainabilityEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  FetchSustainabilityEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchSustainabilityEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

final class TokenExpiredEvent extends CustomerPromiseEvent {}
