part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseState extends Equatable {
  const CustomerPromiseState();

  @override
  List<Object> get props => [];
}

final class CustomerPromiseInitial extends CustomerPromiseState {}

class FetchFirstTimeThrough extends CustomerPromiseState {}

class FetchFirstTimeThroughLoading extends FetchFirstTimeThrough {}

class FetchFirstTimeThroughLoaded extends FetchFirstTimeThrough {
  FetchFirstTimeThroughLoaded(this.firstTimeThrough);

  final FirstTimeThroughEntity firstTimeThrough;

  @override
  List<Object> get props => [firstTimeThrough];
}

class FetchFirstTimeThroughError extends FetchFirstTimeThrough {
  FetchFirstTimeThroughError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class TokenExpiredCustomerPromiseState extends CustomerPromiseState {}