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

class FetchSustainabilityDetail extends CustomerPromiseState {}

class FetchFirstTimeThroughLoading extends FetchFirstTimeThrough {}

class FetchFirstTimeThroughLoaded extends FetchFirstTimeThrough {
  FetchFirstTimeThroughLoaded(this.firstTimeThroughs);

  final List<FirstTimeThroughEntity> firstTimeThroughs;

  @override
  List<Object> get props => [firstTimeThroughs];
}

class FetchFirstTimeThroughError extends FetchFirstTimeThrough {
  FetchFirstTimeThroughError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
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
  FetchFirstTimeThroughCategoryError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchSustainabilityLoading extends FetchSustainability {}

class FetchSustainabilityLoaded extends FetchSustainability {
  FetchSustainabilityLoaded(this.sustainabilties);

  final List<SustainabilityEntity> sustainabilties;
}

class FetchSustainabilityError extends FetchSustainability {
  FetchSustainabilityError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchSustainabilityDetailLoading extends FetchSustainabilityDetail {}

class FetchSustainabilityDetailLoaded extends FetchSustainabilityDetail {
  FetchSustainabilityDetailLoaded(this.sustainabilityDetails);

  final List<SustainabilityDetailEntity> sustainabilityDetails;
}

class FetchSustainabilityDetailError extends FetchSustainabilityDetail {
  FetchSustainabilityDetailError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class TokenExpiredCustomerPromiseState extends CustomerPromiseState {}
