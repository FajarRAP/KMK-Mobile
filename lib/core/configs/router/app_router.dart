import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../common/widgets/main_wrapper_widget.dart';
import '../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../../features/auth/presentation/pages/login_page.dart';
import '../../../features/auth/presentation/pages/profile_page.dart';
import '../../../features/customer_promise/cost_defect/presentation/bloc/cost_defect_bloc.dart';
import '../../../features/customer_promise/cost_defect/presentation/pages/cost_defect_detail_page.dart';
import '../../../features/customer_promise/cost_defect/presentation/pages/cost_defect_page.dart';
import '../../../features/customer_promise/costing_mi_score/presentation/pages/costing_mi_score_page.dart';
import '../../../features/customer_promise/on_time_production/presentation/pages/otp_page.dart';
import '../../../features/customer_promise/presentation/pages/first_time_through_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/first_time_through_page.dart';
import '../../../features/customer_promise/presentation/pages/sustainability_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/sustainability_page.dart';
import '../../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../../features/health_and_safety/accidents/presentation/pages/accidents_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_compliance_detail_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_compliance_page.dart';
import '../../../features/health_and_safety/presentation/pages/critical_near_miss_page.dart';
import '../../../features/manufacturing/assembly_setting_ratio/presentation/pages/assembly_setting_ratio_detail_information_page.dart';
import '../../../features/manufacturing/assembly_setting_ratio/presentation/pages/assembly_setting_ratio_page.dart';
import '../../../features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_detail_information_page.dart';
import '../../../features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_page.dart';
import '../../../features/manufacturing/production/presentation/pages/production_detail_information.dart';
import '../../../features/manufacturing/production/presentation/pages/production_page.dart';
import '../../../features/notification/presentation/pages/notification_page.dart';
import '../../presentation/pages/splash_page.dart';
import '../../di/injections.dart';

const dashboardRoute = 'dashboard';
const loginRoute = 'login';
const notificationRoute = 'notification';
const profileRoute = 'profile';

// customer promise domain
const firstTimeThroughRoute = 'first-time-through';
const auditComplianceRoute = 'audit-compliance';
const auditFindingsRoute = 'audit-findigs';
const sustainabilityRoute = 'sustainability';
const sustainabilityDetailRoute = 'sustainability-detail';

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
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => injection<DashboardBloc>()),
            ],
            child: MainWrapperWidget(child: child),
          );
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
      GoRoute(
        path: '/production',
        name: 'production',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return ProductionPage(startDate: startDate, endDate: endDate);
        },
        routes: [
          GoRoute(
            path: '/production-detail',
            name: 'production-detail',
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final building = state.uri.queryParameters['building'] ?? '';
              final startDate = state.uri.queryParameters['startDate'] ?? '';
              final endDate = state.uri.queryParameters['endDate'] ?? '';

              return ProductionDetailInformation(
                orgId: orgId,
                building: building,
                startDate: startDate,
                endDate: endDate,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/setting-ratio',
        name: 'setting-ratio',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return AssemblySettingRatioPage(
            startDate: startDate,
            endDate: endDate,
          );
        },
        routes: [
          GoRoute(
            path: '/setting-ratio-detail',
            name: 'setting-ratio-detail',
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final building = state.uri.queryParameters['building'] ?? '';
              final startDate = state.uri.queryParameters['startDate'] ?? '';
              final endDate = state.uri.queryParameters['endDate'] ?? '';

              return AssemblySettingRatioDetailInformationPage(
                orgId: orgId,
                building: building,
                startDate: startDate,
                endDate: endDate,
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/cost-budget',
        name: 'cost-budget',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return CostVsBudgetPage(startDate: startDate, endDate: endDate);
        },
        routes: [
          GoRoute(
            path: '/cost-budget-detail',
            name: 'cost-budget-detail',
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
      GoRoute(
        path: '/accidents',
        name: 'accidents',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return AccidentsPage(startDate: startDate, endDate: endDate);
        },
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
        name: 'near-miss',
        builder: (context, state) => const CriticalNearMissPage(),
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
        path: '/first-time-through',
        name: firstTimeThroughRoute,
        builder: (context, state) => const FirstTimeThroughPage(),
        routes: [
          GoRoute(
            path: '/ftt-detail',
            name: 'ftt-detail',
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
        path: '/otp',
        name: 'otp',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return const OtpPage();
        },
        // routes: [
        //   GoRoute(
        //     path: '/otp-detail',
        //     name: 'otp-detail',
        //     builder: (context, state) {
        //       final orgId = state.uri.queryParameters['orgId'] ?? '';
        //       final category = state.uri.queryParameters['category'] ?? '';
        //       final startDate = state.uri.queryParameters['startDate'] ?? '';
        //       final endDate = state.uri.queryParameters['endDate'] ?? '';

        //       return const FttDetailInformationPage();
        //     },
        //   ),
        // ],
      ),
      GoRoute(
        path: '/cost-of-defect',
        name: 'cost-of-defect',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return BlocProvider(
            create: (context) => injection<CostDefectBloc>()
              ..add(GetConcpByOrg(
                startDate: startDate,
                endDate: endDate,
              )),
            child: CostDefectPage(
              startDate: startDate,
              endDate: endDate,
            ),
          );
        },
        routes: [
          GoRoute(
            path: '/cost-of-defect-detail',
            name: 'cost-of-defect-detail',
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final startDate = state.uri.queryParameters['startDate'] ?? '';
              final endDate = state.uri.queryParameters['endDate'] ?? '';
              final type = state.uri.queryParameters['type'] ?? '';

              return BlocProvider(
                create: (context) => injection<CostDefectBloc>(),
                child: CostDefectDetailPage(
                  orgId: orgId,
                  startDate: startDate,
                  endDate: endDate,
                  type: type,
                ),
              );
            },
          ),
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
      GoRoute(
        path: '/costing-mi-score',
        name: 'costing-mi-score',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return CostingMiScorePage(startDate: startDate, endDate: endDate);
        },
      ),
    ],
  );
}
