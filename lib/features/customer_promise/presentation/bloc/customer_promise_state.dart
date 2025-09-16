part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseState extends Equatable {
  const CustomerPromiseState();

  @override
  List<Object> get props => [];
}

final class CustomerPromiseInitial extends CustomerPromiseState {}

class FetchFirstTimeThrough extends CustomerPromiseState {}

class FetchFirstTimeThroughCategory extends CustomerPromiseState {}

class FetchSustainability extends CustomerPromiseState {}

class FetchFirstTimeThroughLoading extends FetchFirstTimeThrough {}

class FetchFirstTimeThroughLoaded extends FetchFirstTimeThrough {
  FetchFirstTimeThroughLoaded(this.firstTimeThroughs);

  final List<FirstTimeThroughEntity> firstTimeThroughs;

  @override
  List<Object> get props => [firstTimeThroughs];
}

class FetchFirstTimeThroughError extends FetchFirstTimeThrough {
  FetchFirstTimeThroughError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class FetchFirstTimeThroughCategoryLoading
    extends FetchFirstTimeThroughCategory {}

class FetchFirstTimeThroughCategoryLoaded
    extends FetchFirstTimeThroughCategory {
  FetchFirstTimeThroughCategoryLoaded(this.categories);

  final List<FirstTimeThroughCategoryEntity> categories;

  @override
  List<Object> get props => [categories];
}

class FetchFirstTimeThroughCategoryError extends FetchFirstTimeThroughCategory {
  FetchFirstTimeThroughCategoryError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class FetchSustainabilityLoading extends FetchSustainability {}

class FetchSustainabilityLoaded extends FetchSustainability {
  FetchSustainabilityLoaded(this.sustainabilties);

  final List<SustainabilityEntity> sustainabilties;
}

class FetchSustainabilityError extends FetchSustainability {
  FetchSustainabilityError(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}

class TokenExpiredCustomerPromiseState extends CustomerPromiseState {}
