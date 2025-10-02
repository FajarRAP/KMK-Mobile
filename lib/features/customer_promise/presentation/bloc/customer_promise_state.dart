part of 'customer_promise_bloc.dart';

sealed class CustomerPromiseState extends Equatable {
  const CustomerPromiseState();

  @override
  List<Object> get props => [];
}

final class CustomerPromiseInitial extends CustomerPromiseState {}

class FetchFirstTimeThrough extends CustomerPromiseState {
  const FetchFirstTimeThrough();
}

class FetchFirstTimeThroughCategory extends CustomerPromiseState {
  const FetchFirstTimeThroughCategory();
}

class FetchSustainability extends CustomerPromiseState {}

class FetchSustainabilityDetail extends CustomerPromiseState {}

class FetchFirstTimeThroughLoading extends FetchFirstTimeThrough {}

class FetchFirstTimeThroughLoaded extends FetchFirstTimeThrough {
  const FetchFirstTimeThroughLoaded(this.firstTimeThroughs, this.thresholds);

  final List<FirstTimeThroughEntity> firstTimeThroughs;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [firstTimeThroughs, thresholds];
}

class FetchFirstTimeThroughError extends FetchFirstTimeThrough {
  const FetchFirstTimeThroughError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchFirstTimeThroughCategoryLoading
    extends FetchFirstTimeThroughCategory {}

class FetchFirstTimeThroughCategoryLoaded
    extends FetchFirstTimeThroughCategory {
  const FetchFirstTimeThroughCategoryLoaded(this.categories, this.thresholds);

  final List<FirstTimeThroughCategoryEntity> categories;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [categories];
}

class FetchFirstTimeThroughCategoryError extends FetchFirstTimeThroughCategory {
  const FetchFirstTimeThroughCategoryError(this.failure);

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
