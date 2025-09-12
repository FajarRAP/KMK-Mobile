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

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

final class TokenExpiredEvent extends CustomerPromiseEvent {}