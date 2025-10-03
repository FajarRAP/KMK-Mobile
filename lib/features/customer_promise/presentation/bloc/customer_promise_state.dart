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

class FetchSustainability extends CustomerPromiseState {
  const FetchSustainability();
}

class FetchSustainabilityDetail extends CustomerPromiseState {
  const FetchSustainabilityDetail();
}

class FetchFirstTimeThroughLoading extends FetchFirstTimeThrough {}

class FetchFirstTimeThroughLoaded extends FetchFirstTimeThrough {
  const FetchFirstTimeThroughLoaded(this.k1Datas, this.k6Datas);

  final (FirstTimeThroughEntity, List<ThresholdEntity>) k1Datas;
  final (FirstTimeThroughEntity, List<ThresholdEntity>) k6Datas;

  @override
  List<Object> get props => [k1Datas, k6Datas];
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
  List<Object> get props => [categories, thresholds];
}

class FetchFirstTimeThroughCategoryError extends FetchFirstTimeThroughCategory {
  const FetchFirstTimeThroughCategoryError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchSustainabilityLoading extends FetchSustainability {}

class FetchSustainabilityLoaded extends FetchSustainability {
  const FetchSustainabilityLoaded(this.k1Datas, this.k6Datas);

  final (SustainabilityEntity, List<ThresholdEntity>) k1Datas;
  final (SustainabilityEntity, List<ThresholdEntity>) k6Datas;

  @override
  List<Object> get props => [k1Datas, k6Datas];
}

class FetchSustainabilityError extends FetchSustainability {
  const FetchSustainabilityError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchSustainabilityDetailLoading extends FetchSustainabilityDetail {}

class FetchSustainabilityDetailLoaded extends FetchSustainabilityDetail {
  const FetchSustainabilityDetailLoaded(
      this.sustainabilityDetails, this.thresholds);

  final List<SustainabilityDetailEntity> sustainabilityDetails;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [sustainabilityDetails, thresholds];
}

class FetchSustainabilityDetailError extends FetchSustainabilityDetail {
  const FetchSustainabilityDetailError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
