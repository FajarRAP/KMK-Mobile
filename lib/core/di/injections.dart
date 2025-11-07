import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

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
import '../../features/customer_promise/data/datasources/customer_promise_local_data_source.dart';
import '../../features/customer_promise/data/datasources/customer_promise_remote_data_source.dart';
import '../../features/customer_promise/data/repository/customer_promise_repository_impl.dart';
import '../../features/customer_promise/domain/repositories/customer_promise_repository.dart';
import '../../features/customer_promise/domain/usecases/fetch_cost_defect_by_organization_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_cost_defect_details_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_cost_defect_qc_accuracy_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_cost_defect_qc_detection_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_costing_mi_score_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_first_time_through_categories_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_first_time_through_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_on_time_production_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_sustainability_detail_use_case.dart';
import '../../features/customer_promise/domain/usecases/fetch_sustainability_use_case.dart';
import '../../features/customer_promise/presentation/bloc/customer_promise_bloc.dart';
import '../../features/dashboard/data/datasources/dashboard_local_data_source.dart';
import '../../features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import '../../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../../features/dashboard/domain/repositories/dashboard_repository.dart';
import '../../features/dashboard/domain/usecases/fetch_dashboard_summaries_map_use_case.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../features/health_and_safety/data/datasources/health_safety_local_data_source.dart';
import '../../features/health_and_safety/data/datasources/health_safety_remote_data_source.dart';
import '../../features/health_and_safety/data/repositories/health_safety_repository_impl.dart';
import '../../features/health_and_safety/domain/repositories/health_safety_repository.dart';
import '../../features/health_and_safety/domain/usecases/fetch_audit_compliance_details_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_audit_compliance_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_audit_findings_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_near_miss_details_use_case.dart';
import '../../features/health_and_safety/domain/usecases/fetch_near_miss_use_case.dart';
import '../../features/health_and_safety/domain/usecases/get_accidents_by_organization_use_case.dart';
import '../../features/health_and_safety/domain/usecases/get_accidents_details_use_case.dart';
import '../../features/health_and_safety/presentation/bloc/health_safety_bloc.dart';
import '../../features/manufacturing/data/datasources/local/manufacturing_local_data_source.dart';
import '../../features/manufacturing/data/datasources/remote/manufacturing_remote_data_source.dart';
import '../../features/manufacturing/data/repositories/manufacturing_repository_impl.dart';
import '../../features/manufacturing/domain/repositories/manufacturing_repository.dart';
import '../../features/manufacturing/domain/usecases/get_cost_budget_by_category_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_cost_budget_by_organization_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_production_by_building_use_case .dart';
import '../../features/manufacturing/domain/usecases/get_production_by_organization_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_setting_ratio_by_building_use_case.dart';
import '../../features/manufacturing/domain/usecases/get_setting_ratio_by_organization_use_case.dart';
import '../../features/manufacturing/presentation/bloc/manufacturing_bloc.dart';
import '../configs/constants/api_endpoints.dart';
import '../configs/constants/constants.dart';
import '../data/datasources/local/target_local_data_source.dart';
import '../data/datasources/local/theme_local_data_source.dart';
import '../data/datasources/local/threshold_local_data_source.dart';
import '../data/datasources/remote/target_remote_data_source.dart';
import '../data/datasources/remote/threshold_remote_data_source.dart';
import '../data/repositories/target_repository_impl.dart';
import '../data/repositories/theme_repository_impl.dart';
import '../data/repositories/threshold_repository_impl.dart';
import '../domain/repositories/target_repository.dart';
import '../domain/repositories/theme_repository.dart';
import '../domain/repositories/threshold_repository.dart';
import '../domain/usecases/cache_theme_mode_use_case.dart';
import '../domain/usecases/clear_theme_mode_use_case.dart';
import '../domain/usecases/fetch_targets_use_case.dart';
import '../domain/usecases/get_theme_mode_use_case.dart';
import '../domain/usecases/get_threshold_by_category_use_case.dart';
import '../network/interceptors.dart';
import '../presentation/blocs/date_filter/date_filter_bloc.dart';
import '../presentation/blocs/network_info/network_info_cubit.dart';
import '../presentation/blocs/theme/theme_bloc.dart';
import '../services/firebase_messaging_service.dart';
import '../services/local_notification_service.dart';
import '../services/network_info_service.dart';

final injection = GetIt.instance;

Future<void> initDependencies() async {
  /// General
  injection.registerSingleton<HiveInterface>(Hive);

  // Network Info
  injection
    ..registerLazySingleton<NetworkInfoService>(() => NetworkInfoServiceImpl(
        internetConnectionChecker: InternetConnectionChecker.instance))
    ..registerLazySingleton(() => NetworkInfoCubit(injection()));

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
    ..registerLazySingleton<ThemeLocalDataSource>(
        () => ThemeLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<ThemeRepository>(
        () => ThemeRepositoryImpl(themeLocalDataSource: injection()))
    ..registerSingleton(CacheThemeModeUseCase(themeRepository: injection()))
    ..registerSingleton(ClearThemeModeUseCase(themeRepository: injection()))
    ..registerSingleton(GetThemeModeUseCase(themeRepository: injection()))
    ..registerLazySingleton(() => ThemeBloc(
        cacheThemeModeUseCase: injection(),
        clearThemeModeUseCase: injection(),
        getThemeModeUseCase: injection()));

  injection
    ..registerLazySingleton<ThresholdLocalDataSource>(
        () => ThresholdLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<ThresholdRemoteDataSource>(
        () => ThresholdRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<ThresholdRepository>(() => ThresholdRepositoryImpl(
        thresholdLocalDataSource: injection(),
        thresholdRemoteDataSource: injection(),
        networkInfoService: injection()))
    ..registerLazySingleton<GetThresholdByCategoryUseCase>(
        () => GetThresholdByCategoryUseCase(thresholdRepository: injection()));

  injection
    ..registerLazySingleton<TargetLocalDataSource>(
        () => TargetLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<TargetRemoteDataSource>(
        () => TargetRemoteDataSourceImpl(dio: injection()))
    ..registerLazySingleton<TargetRepository>(() => TargetRepositoryImpl(
        localDataSource: injection(),
        remoteDataSource: injection(),
        networkInfoService: injection()))
    ..registerSingleton(FetchTargetsUseCase(targetRepository: injection()));

  /// Feature - Authentication
  injectAuthentication();

  /// Feature - Dashboard
  injectDashboard();

  /// Feature - Manufacturing
  injectManufacturing();

  /// Feature - Customer Promise
  injectCustomerPromise();

  /// Feature - Health and Safety
  injectHealthAndSafety();

  injection<Dio>().interceptors.addAll([
    LoggerInterceptor(),
    AuthInterceptor(injection()),
    const CustomErrorInterceptor(),
  ]);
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
      fetchUserAccessUseCase: injection(),
    ),
  );
}

void injectDashboard() {
  injection
    ..registerLazySingleton<DashboardLocalDataSource>(
        () => DashboardLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<DashboardRemoteDataSource>(
        () => DashboardRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<DashboardRepository>(() => DashboardRepositoryImpl(
        dashboardLocalDataSource: injection(),
        dashboardRemoteDataSource: injection(),
        networkInfoService: injection()))
    ..registerSingleton(
        FetchDashboardSummariesMapUseCase(dashboardRepository: injection()))
    ..registerLazySingleton(
      () => DashboardBloc(
          fetchDashboardSummariesMapUseCase: injection(),
          getThresholdByCategoryUseCase: injection()),
    );
}

void injectCustomerPromise() {
  injection
    ..registerLazySingleton<CustomerPromiseLocalDataSource>(
        () => CustomerPromiseLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<CustomerPromiseRemoteDataSource>(
        () => CustomerPromiseRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<CustomerPromiseRepository>(() =>
        CustomerPromiseRepositoryImpl(
            customerPromiseLocalDataSource: injection(),
            customerPromiseRemoteDataSource: injection(),
            networkInfoService: injection()))
    ..registerSingleton(FetchFirstTimeThroughUseCase(repository: injection()))
    ..registerSingleton(
        FetchFirstTimeThroughCategoriesUseCase(repository: injection()))
    ..registerSingleton(FetchSustainabilityUseCase(repository: injection()))
    ..registerSingleton(
        FetchSustainabilityDetailUseCase(repository: injection()))
    ..registerSingleton(FetchOnTimeProductionUseCase(repository: injection()))
    ..registerSingleton(
        FetchCostDefectByOrganizationUseCase(repository: injection()))
    ..registerSingleton(FetchCostDefectDetailsUseCase(repository: injection()))
    ..registerSingleton(
        FetchCostDefectQcDetectionUseCase(repository: injection()))
    ..registerSingleton(
        FetchCostDefectQcAccuracyUseCase(repository: injection()))
    ..registerSingleton(FetchCostingMiScoreUseCase(repository: injection()))
    ..registerLazySingleton<CustomerPromiseBloc>(() => CustomerPromiseBloc(
        fetchFirstTimeThroughUseCase: injection(),
        fetchFirstTimeThroughCategoriesUseCase: injection(),
        fetchSustainabilityUseCase: injection(),
        fetchSustainabilityDetailUseCase: injection(),
        getThresholdByCategoryUseCase: injection(),
        fetchOnTimeProductionUseCase: injection(),
        fetchCostDefectByOrganizationUseCase: injection(),
        fetchCostDefectDetailsUseCase: injection(),
        fetchCostDefectQcDetectionUseCase: injection(),
        fetchCostDefectQcAccuracyUseCase: injection(),
        fetchCostingMiScoreUseCase: injection(),
        fetchTargetsUseCase: injection(),
        organizationIds: Constants.organizationIds));
}

void injectHealthAndSafety() {
  injection
    ..registerLazySingleton<HealthSafetyLocalDataSource>(
        () => HealthSafetyLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<HealthSafetyRemoteDataSource>(
        () => HealthSafetyRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<HealthSafetyRepository>(() =>
        HealthSafetyRepositoryImpl(
            healthSafetyLocalDataSource: injection(),
            healthSafetyRemoteDataSource: injection(),
            networkInfoService: injection()))
    ..registerSingleton(FetchAuditComplianceUseCase(repository: injection()))
    ..registerSingleton(
        FetchAuditComplianceDetailsUseCase(repository: injection()))
    ..registerSingleton(FetchAuditFindingsUseCase(repository: injection()))
    ..registerSingleton(FetchNearMissUseCase(repository: injection()))
    ..registerSingleton(FetchNearMissDetailsUseCase(repository: injection()))
    ..registerSingleton(
        GetAccidentsByOrganizationUseCase(repository: injection()))
    ..registerSingleton(GetAccidentsDetailsUseCase(repository: injection()))
    ..registerLazySingleton<HealthSafetyBloc>(() => HealthSafetyBloc(
        fetchAuditComplianceUseCase: injection(),
        fetchAuditComplianceDetailsUseCase: injection(),
        fetchAuditFindingsUseCase: injection(),
        fetchNearMissUseCase: injection(),
        fetchNearMissDetailsUseCase: injection(),
        getThresholdByCategoryUseCase: injection(),
        getAccidentsByOrganizationUseCase: injection(),
        getAccidentsDetailsUseCase: injection(),
        organizationIds: Constants.organizationIds));
}

void injectManufacturing() {
  injection
    ..registerLazySingleton<ManufacturingLocalDataSource>(
        () => ManufacturingLocalDataSourceImpl(hive: injection()))
    ..registerLazySingleton<ManufacturingRemoteDataSource>(
        () => ManufacturingRemoteDataSourceImpl(client: injection()))
    ..registerLazySingleton<ManufacturingRepository>(() =>
        ManufacturingRepositoryImpl(
            manufacturingLocalDataSource: injection(),
            manufacturingRemoteDataSource: injection(),
            networkInfoService: injection()))
    ..registerLazySingleton<GetProductionByOrganizationUseCase>(() =>
        GetProductionByOrganizationUseCase(
            manufacturingRepository: injection()))
    ..registerLazySingleton<GetProductionByBuildingUseCase>(() =>
        GetProductionByBuildingUseCase(manufacturingRepository: injection()))
    ..registerLazySingleton<GetSettingRatioByOrganizationUseCase>(
        () => GetSettingRatioByOrganizationUseCase(repository: injection()))
    ..registerLazySingleton<GetSettingRatioByBuildingUseCase>(
        () => GetSettingRatioByBuildingUseCase(repository: injection()))
    // ..registerLazySingleton<GetSettingRatioThresholdUseCase>(
    //     () => GetSettingRatioThresholdUseCase(repository: injection()))
    ..registerLazySingleton<GetCostBudgetByOrganizationUseCase>(
        () => GetCostBudgetByOrganizationUseCase(repository: injection()))
    ..registerLazySingleton<GetCostBudgetByCategoryUseCase>(
        () => GetCostBudgetByCategoryUseCase(repository: injection()))
    ..registerLazySingleton<ManufacturingBloc>(
      () => ManufacturingBloc(
        getProductionByOrganizationUseCase: injection(),
        getProductionByBuildingUseCase: injection(),
        getThresholdByCategoryUseCase: injection(),
        getSettingRatioByOrganizationUseCase: injection(),
        getSettingRatioByBuildingUseCase: injection(),
        // getSettingRatioThresholdUseCase: injection(),
        getCostBudgetByOrganizationUseCase: injection(),
        getCostBudgetByCategoryUseCase: injection(),
      ),
    );
}
