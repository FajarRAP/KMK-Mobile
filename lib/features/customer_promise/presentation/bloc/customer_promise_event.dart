part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseEvent extends Equatable {
  const CustomerPromiseEvent();

  @override
  List<Object> get props => [];
}

class BaseEvent extends CustomerPromiseEvent {
  const BaseEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  BaseEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return BaseEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

final class FetchFirstTimeThroughEvent extends BaseEvent {
  const FetchFirstTimeThroughEvent({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}

final class FetchFirstTimeThroughCategoryEvent extends BaseEvent {
  const FetchFirstTimeThroughCategoryEvent({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
    required this.category,
    required this.dataType,
  });

  @override
  FetchFirstTimeThroughCategoryEvent copyWith({
    String? organizationId,
    String? category,
    String? dataType,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchFirstTimeThroughCategoryEvent(
      organizationId: organizationId ?? super.organizationId,
      startDate: startDate ?? super.startDate,
      endDate: endDate ?? super.endDate,
      category: category ?? this.category,
      dataType: dataType ?? this.dataType,
    );
  }

  final String category;
  final String dataType;
}

final class FetchSustainabilityEvent extends BaseEvent {
  const FetchSustainabilityEvent({
    required super.organizationId,
    required super.startDate,
    required super.endDate,
  });
}

final class TokenExpiredEvent extends CustomerPromiseEvent {}
