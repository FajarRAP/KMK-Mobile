import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../common/widgets/main_wrapper_widget.dart';
import '../../../features/auth/presentation/pages/login_page.dart';
import '../../../features/auth/presentation/pages/profile_page.dart';
import '../../../features/customer_promise/cost_defect/presentation/bloc/cost_defect_bloc.dart';
import '../../../features/customer_promise/cost_defect/presentation/pages/cost_defect_detail_page.dart';
import '../../../features/customer_promise/cost_defect/presentation/pages/cost_defect_page.dart';
import '../../../features/customer_promise/costing_mi_score/presentation/bloc/costing_mi_score_bloc.dart';
import '../../../features/customer_promise/costing_mi_score/presentation/pages/costing_mi_score_page.dart';
import '../../../features/customer_promise/on_time_production/presentation/bloc/fotp_bloc.dart';
import '../../../features/customer_promise/on_time_production/presentation/pages/fotp_page.dart';
import '../../../features/customer_promise/presentation/pages/first_time_through_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/first_time_through_page.dart';
import '../../../features/customer_promise/presentation/pages/sustainability_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/sustainability_page.dart';
import '../../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../../features/health_and_safety/accidents/presentation/pages/accidents_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_compliance_detail_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_compliance_page.dart';
import '../../../features/health_and_safety/presentation/pages/critical_near_miss_detail_page.dart';
import '../../../features/health_and_safety/presentation/pages/critical_near_miss_page.dart';
import '../../../features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_detail_information_page.dart';
import '../../../features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_page.dart';
import '../../../features/manufacturing/presentation/pages/production_detail_page.dart';
import '../../../features/manufacturing/presentation/pages/production_page.dart';
import '../../../features/manufacturing/presentation/pages/setting_ratio_detail_page.dart';
import '../../../features/manufacturing/presentation/pages/setting_ratio_page.dart';
import '../../../features/notification/presentation/pages/notification_page.dart';
import '../../di/injections.dart';
import '../../presentation/pages/splash_page.dart';

const dashboardRoute = 'dashboard';
const loginRoute = 'login';
const notificationRoute = 'notification';
const profileRoute = 'profile';

// manufacturing domain
const productionRoute = 'production';
const productionDetailRoute = 'production-detail';
const settingRatioRoute = 'setting-ratio';
const settingRatioDetailRoute = 'setting-ratio-detail';
const costBudgetRoute = 'cost-budget';
const costBudgetDetailRoute = 'cost-budget-detail';

// customer promise domain
const firstTimeThroughRoute = 'first-time-through';
const firstTimeThroughDetailRoute = 'ftt-detail';
const onTimeProductionRoute = 'fotp';
const costOfDefectRoute = 'cost-of-defect';
const costOfDefectDetailRoute = 'cost-of-defect-detail';
const sustainabilityRoute = 'sustainability';
const sustainabilityDetailRoute = 'sustainability-detail';
const costingMiScoreRoute = 'costing-mi-score';

// health and safety domain
const accidentsRoute = 'accidents';
const nearMissRoute = 'near-miss';
const nearMissDetailRoute = 'near-miss-detail';
const auditComplianceRoute = 'audit-compliance';
const auditFindingsRoute = 'audit-findings';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        name: loginRoute,
        builder: (context, state) => const LoginPage(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainWrapperWidget(child: child);
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            name: dashboardRoute,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DashboardPage()),
          ),
          GoRoute(
            path: '/notification',
            name: notificationRoute,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: NotificationPage()),
          ),
          GoRoute(
            path: '/profile',
            name: profileRoute,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ProfilePage()),
          ),
        ],
      ),
      // Manufacturing Routes
      GoRoute(
        path: '/production',
        name: productionRoute,
        builder: (context, state) => const ProductionPage(),
        routes: [
          GoRoute(
            path: 'production-detail',
            name: productionDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final building = state.uri.queryParameters['building'] ?? '';

              return ProductionDetailPage(
                orgId: orgId,
                building: building,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/setting-ratio',
        name: settingRatioRoute,
        builder: (context, state) => const SettingRatioPage(),
        routes: [
          GoRoute(
            path: 'setting-ratio-detail',
            name: settingRatioDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final building = state.uri.queryParameters['building'] ?? '';

              return SettingRatioDetailPage(
                orgId: orgId,
                building: building,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/cost-budget',
        name: costBudgetRoute,
        builder: (context, state) => const CostVsBudgetPage(),
        routes: [
          GoRoute(
            path: '/cost-budget-detail',
            name: costBudgetDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final category = state.uri.queryParameters['category'] ?? '';
              final startDate = state.uri.queryParameters['startDate'] ?? '';
              final endDate = state.uri.queryParameters['endDate'] ?? '';

              return CostVsBudgetDetailInformationPage(
                orgId: orgId,
                category: category,
                startDate: startDate,
                endDate: endDate,
              );
            },
          ),
        ],
      ),

      // Customer Promise Routes
      GoRoute(
        path: '/first-time-through',
        name: firstTimeThroughRoute,
        builder: (context, state) => const FirstTimeThroughPage(),
        routes: [
          GoRoute(
            path: '/ftt-detail',
            name: firstTimeThroughDetailRoute,
            builder: (context, state) {
              final map = state.extra as Map<String, String>;
              final organizationId = '${map['organizationId']}';
              final [category, dataType] = '${map['navigation']}'.split(';');

              return FirstTimeThroughDetailPage(
                organizationId: organizationId,
                category: category,
                dataType: dataType,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/fotp',
        name: onTimeProductionRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => injection<FotpBloc>(),
          child: const FotpPage(),
        ),
      ),
      GoRoute(
        path: '/cost-of-defect',
        name: costOfDefectRoute,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => injection<CostDefectBloc>(),
            child: const CostDefectPage(),
          );
        },
        routes: [
          GoRoute(
            path: '/cost-of-defect-detail',
            name: costOfDefectDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final type = state.uri.queryParameters['type'] ?? '';

              return BlocProvider(
                create: (context) => injection<CostDefectBloc>(),
                child: CostDefectDetailPage(
                  orgId: orgId,
                  type: type,
                ),
              );
            },
          )
        ],
      ),
      GoRoute(
        path: '/sustainability',
        name: sustainabilityRoute,
        builder: (context, state) => const SustainabilityPage(),
        routes: <RouteBase>[
          GoRoute(
            path: '/sustainability-detail',
            name: sustainabilityDetailRoute,
            builder: (context, state) {
              final extras = state.extra as Map<String, dynamic>;
              final organizationId = extras['organizationId'] as String;
              final bucketName = extras['bucketName'] as String;
              final groupName = extras['groupName'] as String;

              return SustainabilityDetailPage(
                organizationId: organizationId,
                bucketName: bucketName,
                groupName: groupName,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/costing-mi-score',
        name: costingMiScoreRoute,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => injection<CostingMiScoreBloc>(),
            child: const CostingMiScorePage(),
          );
        },
      ),

      // Health and Safety Routes
      GoRoute(
        path: '/accidents',
        name: accidentsRoute,
        builder: (context, state) => const AccidentsPage(),
        // routes: [
        //   GoRoute(
        //     path: '/accidents-detail',
        //     name: 'accidents-detail',
        //     builder: (context, state) {
        //       final orgId = state.uri.queryParameters['orgId'] ?? '';
        //       final category = state.uri.queryParameters['category'] ?? '';
        //       final startDate = state.uri.queryParameters['startDate'] ?? '';
        //       final endDate = state.uri.queryParameters['endDate'] ?? '';

        //       return CostVsBudgetDetailInformationPage(
        //         orgId: orgId,
        //         category: category,
        //         startDate: startDate,
        //         endDate: endDate,
        //       );
        //     },
        //   ),
        // ],
      ),
      GoRoute(
        path: '/near-miss',
        name: nearMissRoute,
        builder: (context, state) => const CriticalNearMissPage(),
        routes: [
          GoRoute(
            path: '/near-miss-detail',
            name: nearMissDetailRoute,
            builder: (context, state) {
              final organizationId =
                  state.uri.queryParameters['organizationId'] ?? '';
              final location = state.uri.queryParameters['location'] ?? '';

              return CriticalNearMissDetailPage(
                organizationId: organizationId,
                location: location,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/audit-compliance',
        name: auditComplianceRoute,
        builder: (context, state) => const AuditCompliancePage(),
        routes: [
          GoRoute(
            path: '/audit-findings',
            name: auditFindingsRoute,
            builder: (context, state) => AuditComplianceDetailPage(
              organizationId: '${state.extra}',
            ),
          ),
        ],
      ),
    ],
  );
}
