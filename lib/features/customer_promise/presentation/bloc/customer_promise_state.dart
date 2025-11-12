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

class FetchOnTimeProductionState extends CustomerPromiseState {
  const FetchOnTimeProductionState();
}

class FetchCostDefectByOrganizationState extends CustomerPromiseState {
  const FetchCostDefectByOrganizationState();
}

class FetchCostDefectDetailsState extends CustomerPromiseState {
  const FetchCostDefectDetailsState();
}

class FetchCostDefectQcDetectionState extends CustomerPromiseState {
  const FetchCostDefectQcDetectionState();
}

class FetchCostDefectQcAccuracyState extends CustomerPromiseState {
  const FetchCostDefectQcAccuracyState();
}

class FetchSustainability extends CustomerPromiseState {
  const FetchSustainability();
}

class FetchSustainabilityDetail extends CustomerPromiseState {
  const FetchSustainabilityDetail();
}

class FetchCostingMiScoreState extends CustomerPromiseState {
  const FetchCostingMiScoreState();
}

class FetchFirstTimeThroughLoading extends FetchFirstTimeThrough {
  const FetchFirstTimeThroughLoading();
}

class FetchFirstTimeThroughSuccess extends FetchFirstTimeThrough {
  const FetchFirstTimeThroughSuccess({required this.datas});

  final List<(ThresholdEntity, FirstTimeThroughEntity)> datas;

  @override
  List<Object> get props => [datas];
}

class FetchFirstTimeThroughFailure extends FetchFirstTimeThrough {
  const FetchFirstTimeThroughFailure(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchFirstTimeThroughCategoryLoading
    extends FetchFirstTimeThroughCategory {
  const FetchFirstTimeThroughCategoryLoading();
}

class FetchFirstTimeThroughCategorySuccess
    extends FetchFirstTimeThroughCategory {
  const FetchFirstTimeThroughCategorySuccess({required this.data});

  final (List<ThresholdEntity>, List<FirstTimeThroughCategoryEntity>) data;

  @override
  List<Object> get props => [data];
}

class FetchFirstTimeThroughCategoryFailure
    extends FetchFirstTimeThroughCategory {
  const FetchFirstTimeThroughCategoryFailure(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchOnTimeProductionLoading extends FetchOnTimeProductionState {}

class FetchOnTimeProductionSuccess extends FetchOnTimeProductionState {
  final Map<String, List<OnTimeProductionEntity>> allOnTimeProductions;
  final Map<String, ThresholdEntity> allThresholds;

  FetchOnTimeProductionSuccess({
    required this.allOnTimeProductions,
    required this.allThresholds,
  });
}

class FetchOnTimeProductionFailure extends FetchOnTimeProductionState {
  final Failure failure;

  FetchOnTimeProductionFailure({required this.failure});
}

class FetchCostDefectByOrganizationLoading
    extends FetchCostDefectByOrganizationState {}

class FetchCostDefectByOrganizationSuccess
    extends FetchCostDefectByOrganizationState {
  const FetchCostDefectByOrganizationSuccess({
    required this.k1Datas,
    required this.k6Datas,
  });

  final (List<CostDefectOrganizationEntity>, List<ThresholdEntity>) k1Datas;
  final (List<CostDefectOrganizationEntity>, List<ThresholdEntity>) k6Datas;

  @override
  List<Object> get props => [k1Datas, k6Datas];
}

class FetchCostDefectByOrganizationFailure
    extends FetchCostDefectByOrganizationState {
  const FetchCostDefectByOrganizationFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchCostDefectDetailsLoading extends FetchCostDefectDetailsState {}

class FetchCostDefectDetailsSuccess extends FetchCostDefectDetailsState {
  const FetchCostDefectDetailsSuccess({
    required this.costDefects,
    required this.threshold,
    required this.thresholds,
  });

  final dynamic costDefects;
  final ThresholdEntity threshold;
  final List<ThresholdEntity> thresholds;

  @override
  List<Object> get props => [costDefects, threshold, thresholds];
}

class FetchCostDefectDetailsFailure extends FetchCostDefectDetailsState {
  const FetchCostDefectDetailsFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchCostingMiScoreLoading extends FetchCostingMiScoreState {}

class FetchCostingMiScoreSuccess extends FetchCostingMiScoreState {
  const FetchCostingMiScoreSuccess({
    required this.costingMiScores,
    required this.threshold,
    required this.thresholds,
  });

  final List<CostingMiScoreEntity> costingMiScores;
  final List<ThresholdEntity> thresholds;
  final ThresholdEntity threshold;

  String get totalScore => costingMiScores
      .map((costingMiScore) => costingMiScore.finalScore.toDouble)
      .fold(0.0, (sum, item) => sum + item)
      .toStringAsFixed(0);

  @override
  List<Object> get props => [costingMiScores, thresholds, threshold];
}

class FetchCostingMiScoreFailure extends FetchCostingMiScoreState {
  const FetchCostingMiScoreFailure({required this.failure});

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchSustainabilityLoading extends FetchSustainability {
  const FetchSustainabilityLoading();
}

class FetchSustainabilitySuccess extends FetchSustainability {
  const FetchSustainabilitySuccess({required this.datas});

  final List<(List<ThresholdEntity>, SustainabilityEntity)> datas;

  @override
  List<Object> get props => [datas];
}

class FetchSustainabilityFailure extends FetchSustainability {
  const FetchSustainabilityFailure(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}

class FetchSustainabilityDetailLoading extends FetchSustainabilityDetail {}

class FetchSustainabilityDetailLoaded extends FetchSustainabilityDetail {
  const FetchSustainabilityDetailLoaded(
    this.sustainabilityDetails,
    this.thresholds,
    this.targets,
  );

  final List<SustainabilityDetailEntity> sustainabilityDetails;
  final List<ThresholdEntity> thresholds;
  final List<TargetEntity> targets;

  @override
  List<Object> get props => [sustainabilityDetails, thresholds, targets];
}

class FetchSustainabilityDetailError extends FetchSustainabilityDetail {
  const FetchSustainabilityDetailError(this.failure);

  final Failure failure;

  @override
  List<Object> get props => [failure];
}
