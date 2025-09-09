part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseState extends Equatable {
  const CustomerPromiseState();

  @override
  List<Object> get props => [];
}

final class CustomerPromiseInitial extends CustomerPromiseState {}

class FetchFirstTimeThrough extends CustomerPromiseState {}

class FetchFirstTimeThroughLoading extends CustomerPromiseState {}

class FetchFirstTimeThroughLoaded extends CustomerPromiseState {
  const FetchFirstTimeThroughLoaded(this.firstTimeThrough);

  final List<FirstTimeThroughEntity> firstTimeThrough;

  @override
  List<Object> get props => [firstTimeThrough];
}

class FetchFirstTimeThroughError extends CustomerPromiseState {
  const FetchFirstTimeThroughError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
