part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseEvent extends Equatable {
  const CustomerPromiseEvent();

  @override
  List<Object> get props => [];
}

final class FetchFirstTimeThroughEvent extends CustomerPromiseEvent {
  const FetchFirstTimeThroughEvent({
    required this.startDate,
    required this.endDate,
  });

  FetchFirstTimeThroughEvent copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchFirstTimeThroughEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object> get props => [startDate, endDate];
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

  @override
  List<Object> get props =>
      [organizationId, startDate, endDate, category, dataType];
}

final class FetchSustainabilityEvent extends CustomerPromiseEvent {
  const FetchSustainabilityEvent({
    required this.startDate,
    required this.endDate,
  });

  FetchSustainabilityEvent copyWith({
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return FetchSustainabilityEvent(
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object> get props => [startDate, endDate];
}

class FetchSustainabilityDetailEvent extends CustomerPromiseEvent {
  const FetchSustainabilityDetailEvent({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
    required this.bucketName,
    required this.groupName,
  });

  FetchSustainabilityDetailEvent copyWith({
    String? organizationId,
    DateTime? startDate,
    DateTime? endDate,
    String? bucketName,
    String? groupName,
  }) {
    return FetchSustainabilityDetailEvent(
      organizationId: organizationId ?? this.organizationId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      bucketName: bucketName ?? this.bucketName,
      groupName: groupName ?? this.groupName,
    );
  }

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
  final String bucketName;
  final String groupName;

  @override
  List<Object> get props =>
      [organizationId, startDate, endDate, bucketName, groupName];
}
