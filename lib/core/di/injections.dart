import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';

import '../../features/auth/data/datasources/auth_local_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repository/auth_repository.dart';
import '../../features/auth/domain/usecases/fetch_user_access_use_case.dart';
import '../../features/auth/domain/usecases/get_access_token_use_case.dart';
import '../../features/auth/domain/usecases/get_remember_me_use_case.dart';
import '../../features/auth/domain/usecases/get_user_from_local_use_case.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/customer_promise/cost_defect/data/data_sources/cost_defect_remote_data_source.dart';
import '../../features/customer_promise/cost_defect/data/repositories/cost_defect_repository_impl.dart';
import '../../features/customer_promise/cost_defect/domain/repositories/cost_defect_repository.dart';
import '../../features/customer_promise/cost_defect/domain/use_cases/get_concp_by_org_use_case.dart';
import '../../features/customer_promise/cost_defect/domain/use_cases/get_concp_detail_use_case.dart';
import '../../features/customer_promise/cost_defect/domain/use_cases/get_concp_hfpa_pass_rate_use_case.dart';
import '../../features/customer_promise/cost_defect/domain/use_cases/get_concp_qc_accuracy_use_case.dart';
import '../../features/customer_promise/cost_defect/domain/use_cases/get_concp_threshold_by_threshold_name_use_case.dart';
import '../../features/customer_promise/cost_defect/domain/use_cases/get_concp_thresholds_use_case.dart';
import '../../features/customer_promise/cost_defect/presentation/bloc/cost_defect_bloc.dart';
import '../../features/customer_promise/costing_mi_score/data/datasources/remote/costing_mi_score_remote_datasource.dart';
import '../../features/customer_promise/costing_mi_score/data/repositories/costing_mi_score_repository_impl.dart';
import '../../features/customer_promise/costing_mi_score/domain/repositories/costing_mi_score_repository.dart';
import '../../features/customer_promise/costing_mi_score/domain/usecases/assign_costing_mi_score_color_usecase.dart';
import '../../features/customer_promise/costing_mi_score/domain/usecases/get_costing_mi_score_bucket_color_usecase.dart';
import '../../features/customer_promise/costing_mi_score/domain/usecases/get_costing_mi_score_usecase.dart';
import '../../features/customer_promise/costing_mi_score/presentation/bloc/costing_mi_score_bloc.dart';
import '../../features/customer_promise/data/datasources/customer_promise_remote_data_source.dart';
import '../../features/customer_promise/data/repository/customer_promise_repository_impl.dart';
import '../../features/customer_promise/domain/repositories/customer_promise_repository.dart';
import '../../features/customer_promise/domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_first_time_through_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_sustainability_use_case.dart';
import '../../features/customer_promise/on_time_production/data/data_source/fotp_remote_data_source.dart';
import '../../features/customer_promise/on_time_production/data/repositories/fotp_repository_impl.dart';
import '../../features/customer_promise/on_time_production/domain/repositories/fotp_repository.dart';
import '../../features/customer_promise/on_time_production/domain/use_case/get_fotp_by_org_use_case.dart';
import '../../features/customer_promise/on_time_production/domain/use_case/get_fotp_thresholds_use_case.dart';
import '../../features/customer_promise/on_time_production/presentation/bloc/fotp_bloc.dart';
import '../../features/customer_promise/presentation/bloc/customer_promise_bloc.dart';
import '../../features/customer_promise/sustainability/data/datasources/remote/sustainability_remote_datasource.dart';
import '../../features/customer_promise/sustainability/data/repositories/sustainability_repository_impl.dart';
import '../../features/customer_promise/sustainability/domain/repositories/sustainability_repository.dart';
import '../../features/customer_promise/sustainability/domain/usecases/assign_color_usecase.dart';
import '../../features/customer_promise/sustainability/domain/usecases/get_sustainability_by_organization_usecase.dart';
import '../../features/customer_promise/sustainability/domain/usecases/get_sustainability_thresholds_usecase.dart';
import '../../features/customer_promise/sustainability/domain/usecases/reorder_buckets_usecase.dart';
import '../../features/customer_promise/sustainability/domain/usecases/reorder_groups_usecase%20.dart';
import '../../features/customer_promise/sustainability/presentation/bloc/sustainability_bloc.dart';
import '../../features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import '../../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../../features/dashboard/domain/repositories/dashboard_repository.dart';
import '../../features/dashboard/domain/usecases/fetch_dashboard_summaries_map_use_case.dart';
import '../../features/dashboard/domain/usecases/fetch_dashboard_summaries_use_case.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../features/health_and_safety/accidents/data/datasources/accidents_remote_data_source.dart';
import '../../features/health_and_safety/accidents/data/repositories/accidents_repository_impl.dart';
import '../../features/health_and_safety/accidents/domain/repositories/accidents_repository.dart';
import '../../features/health_and_safety/accidents/domain/usecases/get_accidents_by_organization_usecase.dart';
import '../../features/health_and_safety/accidents/presentation/bloc/accidents_bloc.dart';
import '../../features/health_and_safety/data/datasources/health_safety_remote_data_sources.dart';
import '../../features/health_and_safety/data/repositories/health_safety_repositories_impl.dart';
import '../../features/health_and_safety/domain/repositories/health_safety_repositories.dart';
import '../../features/health_and_safety/domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_audit_findings_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_hse_thresholds_by_threshold_name_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_near_miss_use_case.dart';
import '../../features/health_and_safety/presentation/bloc/health_safety_bloc.dart';
import '../../features/manufacturing/cost_vs_budget/data/datasources/cost_budget_remote_data_source.dart';
import '../../features/manufacturing/cost_vs_budget/data/repositories/cost_budget_repository_impl.dart';
import '../../features/manufacturing/cost_vs_budget/domain/repositories/cost_budget_repository.dart';
import '../../features/manufacturing/cost_vs_budget/domain/usecases/get_cost_budget_by_category.dart';
import '../../features/manufacturing/cost_vs_budget/domain/usecases/get_cost_budget_by_organization_usecase.dart';
import '../../features/manufacturing/cost_vs_budget/presentation/bloc/cost_budget_bloc.dart';
import '../../features/manufacturing/data/datasources/remote/manufacturing_remote_data_source.dart';
import '../../features/manufacturing/data/repositories/manufacturing_repository_impl.dart';
import '../../features/manufacturing/domain/repositories/manufacturing_repository.dart';
import '../../features/manufacturing/domain/usecases/get_production_by_building_use_case .dart';
import '../../features/manufacturing/domain/usecases/get_production_by_organization_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_setting_ratio_threshold_use_case.dart';
import '../../features/manufacturing/presentation/bloc/manufacturing_bloc.dart';
import '../configs/constants/api_endpoints.dart';
import '../data/datasources/remote/threshold_remote_data_source.dart';
import '../data/repositories/threshold_repository_impl.dart';
import '../domain/repositories/threshold_repository.dart';
import '../domain/usecases/get_threshold_by_category_use_case.dart';
import '../network/interceptors.dart';
import '../presentation/blocs/date_filter/date_filter_bloc.dart';
import '../services/firebase_messaging_service.dart';
import '../services/local_notification_service.dart';

final injection = GetIt.instance;

Future<void> initDependencies() async {
  /// General
  injection.registerSingleton<HiveInterface>(Hive);

  injection.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: apiUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 6),
      ),
    ),
  );

  injection.registerLazySingleton<FirebaseMessagingService>(
    () => FirebaseMessagingService(),
  );

  injection.registerLazySingleton<LocalNotificationService>(
    () => LocalNotificationService(),
  );

  injection.registerLazySingleton<DateFilterBloc>(
    () => DateFilterBloc(),
  );

  injection
    ..registerLazySingleton<ThresholdRemoteDataSource>(
        () => ThresholdRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<ThresholdRepository>(
        () => ThresholdRepositoryImpl(thresholdRemoteDataSource: injection()))
    ..registerLazySingleton<GetThresholdByCategoryUseCase>(
        () => GetThresholdByCategoryUseCase(thresholdRepository: injection()));

  /// Feature - Authentication
  injectAuthentication();

  /// Feature - Dashboard
  injectDashboard();

  /// Feature - Setting Ratio
  // injectSettingRatio();
  injectManufacturing();

  /// Feature - Cost and Buget
  injectCostAndBudget();

  /// Feature - Accidents
  injectAccidents();

  /// Feature - Sustainability
  injectSustainability();

  /// Feature - Costing Mi Score
  injectCostingMiScore();

  /// Feature - Customer Promise
  injectCustomerPromise();

  /// Feature - Health and Safety
  injectHealthAndSafety();

  /// Feature - Cost Defect
  injectCostDefect();

  /// Feature - Fotp
  injectFotp();
  injection<Dio>().interceptors.addAll([
    LoggerInterceptor(),
    AuthInterceptor(injection()),
    const CustomErrorInterceptor(),
  ]);
}

void injectFotp() {
  injection
    ..registerLazySingleton<FotpRemoteDataSource>(
      () => FotpRemoteDataSourceImpl(),
    )
    ..registerLazySingleton<FotpRepository>(
      () => FotpRepositoryImpl(),
    )
    ..registerLazySingleton<GetFotpByOrgUseCase>(
      () => GetFotpByOrgUseCase(),
    )
    ..registerLazySingleton<GetFotpThresholdsUseCase>(
      () => GetFotpThresholdsUseCase(),
    )
    ..registerFactory(
      () => FotpBloc(),
    );
}

void injectCostDefect() {
  injection
    ..registerLazySingleton<CostDefectRemoteDataSource>(
      () => CostDefectRemoteDataSourceImpl(),
    )
    ..registerLazySingleton<CostDefectRepository>(
      () => CostDefectRepositoryImpl(),
    )
    ..registerLazySingleton<GetConcpByOrgUseCase>(
      () => GetConcpByOrgUseCase(),
    )
    ..registerLazySingleton<GetConcpDetailUseCase>(
      () => GetConcpDetailUseCase(),
    )
    ..registerLazySingleton<GetConcpHfpaPassRateUseCase>(
      () => GetConcpHfpaPassRateUseCase(),
    )
    ..registerLazySingleton<GetConcpQcAccuracyUseCase>(
      () => GetConcpQcAccuracyUseCase(),
    )
    ..registerLazySingleton<GetConcpThresholdsUseCase>(
      () => GetConcpThresholdsUseCase(),
    )
    ..registerLazySingleton<GetConcpThresholdByThresholdNameUseCase>(
      () => GetConcpThresholdByThresholdNameUseCase(),
    )
    ..registerFactory(
      () => CostDefectBloc(),
    );
}

void injectCostingMiScore() {
  // Datasource
  injection.registerLazySingleton<CostingMiScoreRemoteDataSource>(
    () => CostingMiScoreRemoteDataSourceImpl(),
  );
  // Repository
  injection.registerLazySingleton<CostingMiScoreRepository>(
    () => CostingMiScoreRepositoryImpl(),
  );
  // Usecase
  injection.registerLazySingleton<AssignCostingMiScoreColorUsecase>(
      () => AssignCostingMiScoreColorUsecase());
  injection.registerLazySingleton<GetCostingMiScoreUseCase>(
      () => GetCostingMiScoreUseCase());
  injection.registerLazySingleton<GetCostingMiScoreBucketColorUsecCase>(
      () => GetCostingMiScoreBucketColorUsecCase());
  // Bloc
  injection.registerFactory(() => CostingMiScoreBloc());
}

void injectAuthentication() {
  // Datasource
  injection
    ..registerSingleton<AuthLocalDataSource>(
        AuthLocalDataSourceImpl(hive: injection()))
    ..registerSingleton<AuthRemoteDataSource>(
      AuthRemoteDataSourcesImpl(client: injection()),
    );

  // Repository
  injection.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(
      authRemoteDatasource: injection(),
      authLocalDataSource: injection(),
    ),
  );

  // Usecases
  injection
    ..registerSingleton<LoginUseCase>(LoginUseCase(authRepository: injection()))
    ..registerSingleton<FetchUserAccessUseCase>(
        FetchUserAccessUseCase(authRepository: injection()))
    ..registerSingleton<GetAccessTokenUseCase>(
        GetAccessTokenUseCase(authRepository: injection()))
    ..registerSingleton<GetRememberMeUseCase>(
        GetRememberMeUseCase(authRepository: injection()))
    ..registerSingleton<LogoutUseCase>(
        LogoutUseCase(authRepository: injection()))
    ..registerSingleton<GetUserFromLocalUseCase>(
        GetUserFromLocalUseCase(authRepository: injection()));

  // Bloc
  injection.registerLazySingleton(
    () => AuthBloc(
      getRememberMeUseCase: injection(),
      getUserFromLocalUseCase: injection(),
      loginUseCase: injection(),
      logoutUseCase: injection(),
    ),
  );
}

void injectDashboard() {
  injection
    ..registerLazySingleton<DashboardRemoteDataSource>(
        () => DashboardRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<DashboardRepository>(
        () => DashboardRepositoryImpl(dashboardRemoteDataSource: injection()))
    ..registerSingleton(
        FetchDashboardSummariesUseCase(dashboardRepository: injection()))
    ..registerSingleton(
        FetchDashboardSummariesMapUseCase(dashboardRepository: injection()))
    ..registerLazySingleton(
      () => DashboardBloc(
          fetchDashboardSummariesUseCase: injection(),
          fetchDashboardSummariesMapUseCase: injection(),
          getThresholdByCategoryUseCase: injection()),
    );
}

void injectCostAndBudget() {
  // Datasource
  injection.registerSingleton<CostBudgetRemoteDataSource>(
    CostBudgetRemoteDataSourceImpl(),
  );
  // Repository
  injection.registerSingleton<CostBudgetRepository>(
    CostBudgetRepositoryImpl(costBudgetRemoteDataSource: injection()),
  );
  // Usecase
  injection.registerSingleton<GetCostBudgetByOrganizationUseCase>(
    GetCostBudgetByOrganizationUseCase(costBudgetRepository: injection()),
  );
  injection.registerSingleton<GetCostBudgetByCategoryUseCase>(
    GetCostBudgetByCategoryUseCase(costBudgetRepository: injection()),
  );
  // Bloc
  injection.registerFactory(
    () => CostBudgetBloc(
      getCostBudgetByOrganizationUseCase: injection(),
      getCostBudgetByCategoryUseCase: injection(),
      getAccessTokenUseCase: injection(),
    ),
  );
}

void injectAccidents() {
  // Datasource
  injection.registerSingleton<AccidentsRemoteDataSource>(
    AccidentsRemoteDataSourceImpl(),
  );
  // Repository
  injection.registerSingleton<AccidentsRepository>(
    AccidentsRepositoryImpl(accidentsRemoteDataSource: injection()),
  );
  // Usecase
  injection.registerSingleton<GetAccidentsByOrganizationUsecase>(
    GetAccidentsByOrganizationUsecase(accidentsRepository: injection()),
  );
  // Bloc
  injection.registerFactory(
    () => AccidentsBloc(
      getAccidentsByOrganizationUsecase: injection(),
      getAccessTokenUseCase: injection(),
    ),
  );
}

void injectSustainability() {
  // Datasource
  injection.registerSingleton<SustainabilityRemoteDataSource>(
    SustainabilityRemoteDatasourceImpl(),
  );
  // Repository
  injection.registerSingleton<SustainabilityRepository>(
    SustainabilityRepositoryImpl(sustainabilityRemoteDatasource: injection()),
  );
  // Usecase
  injection.registerSingleton<AssignColorUseCase>(AssignColorUseCase());
  injection.registerSingleton<ReorderBucketsUseCase>(ReorderBucketsUseCase());
  injection.registerSingleton<ReorderGroupsUseCase>(ReorderGroupsUseCase());
  injection.registerSingleton<GetSustainabilityThresholdsUseCase>(
    GetSustainabilityThresholdsUseCase(sustainabilityRepository: injection()),
  );
  injection.registerSingleton<GetSustainabilityByOrganizationUseCase>(
    GetSustainabilityByOrganizationUseCase(
      sustainabilityRepository: injection(),
      assignColorUseCase: injection(),
      reorderBucketsUseCase: injection(),
      reorderGroupsUsecase: injection(),
    ),
  );
  // Bloc
  injection.registerFactory(
    () => SustainabilityBloc(
      getSustainabilityByOrganizationUseCase: injection(),
      reorderBucketsUsecase: injection(),
      getAccessTokenUseCase: injection(),
    ),
  );
}

void injectCustomerPromise() {
  injection
    ..registerLazySingleton<CustomerPromiseRemoteDataSource>(
        () => CustomerPromiseRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<CustomerPromiseRepository>(() =>
        CustomerPromiseRepositoryImpl(
            customerPromiseRemoteDataSource: injection()))
    ..registerLazySingleton<CustomerPromiseBloc>(() => CustomerPromiseBloc(
        fetchFirstTimeThroughUseCase:
            FetchFirstTimeThroughUseCase(repository: injection()),
        fetchFirstTimeThroughCategoriesUseCase:
            FetchFirstTimeThroughCategoriesUseCase(repository: injection()),
        fetchSustainabilityUseCase:
            FetchSustainabilityUseCase(repository: injection()),
        fetchSustainabilityDetailUseCase:
            FetchSustainabilityDetailUseCase(repository: injection()),
        getThresholdByCategoryUseCase: injection()));
}

void injectHealthAndSafety() {
  injection
    ..registerLazySingleton<HealthSafetyRemoteDataSources>(
        () => HealthSafetyRemoteDataSourcesImpl(client: injection()))
    ..registerLazySingleton<HealthSafetyRepositories>(() =>
        HealthSafetyRepositoriesImpl(
            healthSafetyRemoteDataSources: injection()))
    ..registerSingleton(FetchAuditComplianceUseCase(repositories: injection()))
    ..registerSingleton(FetchAuditFindingsUseCase(repositories: injection()))
    ..registerSingleton(FetchNearMissUseCase(repositories: injection()))
    ..registerSingleton(FetchNearMissDetailsUseCase(repositories: injection()))
    ..registerSingleton(
        FetchHseThresholdsByThresholdNameUseCase(repositories: injection()))
    ..registerLazySingleton<HealthSafetyBloc>(() => HealthSafetyBloc(
        fetchAuditComplianceUseCase: injection(),
        fetchAuditFindingsUseCase: injection(),
        fetchNearMissUseCase: injection(),
        fetchNearMissDetailsUseCase: injection(),
        fetchHseThresholdsByThresholdNameUseCase: injection(),
        getThresholdByCategoryUseCase: injection()));
}

void injectManufacturing() {
  injection
    ..registerLazySingleton<ManufacturingRemoteDataSource>(
        () => ManufacturingRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<ManufacturingRepository>(
        () => ManufacturingRepositoryImpl(remoteDataSource: injection()))
    ..registerLazySingleton<GetProductionByOrganizationUseCase>(() =>
        GetProductionByOrganizationUseCase(
            manufacturingRepository: injection()))
    ..registerLazySingleton<GetProductionByBuildingUseCase>(() =>
        GetProductionByBuildingUseCase(manufacturingRepository: injection()))
    ..registerLazySingleton<GetSettingRatioByOrganizationUseCase>(
        () => GetSettingRatioByOrganizationUseCase(repository: injection()))
    ..registerLazySingleton<GetSettingRatioByBuildingUseCase>(
        () => GetSettingRatioByBuildingUseCase(repository: injection()))
    ..registerLazySingleton<GetSettingRatioThresholdUseCase>(
        () => GetSettingRatioThresholdUseCase(repository: injection()))
    ..registerLazySingleton<ManufacturingBloc>(
      () => ManufacturingBloc(
          getProductionByOrganizationUseCase: injection(),
          getProductionByBuildingUseCase: injection(),
          getThresholdByCategoryUseCase: injection(),
          getSettingRatioByOrganizationUseCase: injection(),
          getSettingRatioByBuildingUseCase: injection(),
          getSettingRatioThresholdUseCase: injection()),
    );
}
