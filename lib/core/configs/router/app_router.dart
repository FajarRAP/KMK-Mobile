import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/features/customer_promise/cost_defect/presentation/bloc/cost_defect_bloc.dart';

import '../../../common/widgets/main_wrapper_widget.dart';
import '../../../features/auth/presentation/bloc/login_bloc.dart';
import '../../../features/auth/presentation/pages/login_page.dart';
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
import '../../../features/health_and_safety/audit_compliance/presentation/pages/audit_compliance_detail_information_page.dart';
import '../../../features/health_and_safety/audit_compliance/presentation/pages/audit_compliance_page.dart';
import '../../../features/health_and_safety/critical_near_miss/presentation/pages/critical_near_miss_page.dart';
import '../../../features/manufacturing/assembly_setting_ratio/presentation/pages/assembly_setting_ratio_detail_information_page.dart';
import '../../../features/manufacturing/assembly_setting_ratio/presentation/pages/assembly_setting_ratio_page.dart';
import '../../../features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_detail_information_page.dart';
import '../../../features/manufacturing/cost_vs_budget/presentation/pages/cost_vs_budget_page.dart';
import '../../../features/manufacturing/production/presentation/pages/production_detail_information.dart';
import '../../../features/manufacturing/production/presentation/pages/production_page.dart';
import '../../../features/notification/presentation/pages/notification_page.dart';
import '../../../features/profile/presentation/pages/profile_page.dart';
import '../../../features/splash/presentation/bloc/splash_bloc.dart';
import '../../../features/splash/presentation/pages/splash_page.dart';
import '../../di/injections.dart';

const firstTimeThroughRoute = 'first-time-through';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => BlocProvider(
          create: (context) => injection<SplashBloc>(),
          child: const SplashPage(),
        ),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => BlocProvider(
          create: (context) => injection<LoginBloc>(),
          child: const LoginPage(),
        ),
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
            name: 'dashboard',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DashboardPage()),
          ),
          GoRoute(
            path: '/notification',
            name: 'notification',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: NotificationPage()),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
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
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return const CriticalNearMissPage();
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
        path: '/first-time-through',
        name: 'first-time-through',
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
          name: 'sustainability',
          builder: (context, state) => const SustainabilityPage(),
          routes: <RouteBase>[
            GoRoute(
              path: '/sustainability-detail',
              name: 'sustainability-detail',
              builder: (context, state) => SustainabilityDetailPage(
                groupName: '${state.extra}',
              ),
            ),
          ]
          // builder: (context, state) {
          // final startDate = state.uri.queryParameters['startDate'] ?? '';
          // final endDate = state.uri.queryParameters['endDate'] ?? '';

          // return SustainabilityPage(startDate: startDate, endDate: endDate);
          // },
          ),
      GoRoute(
        path: '/audit-compliance',
        name: 'audit-compliance',
        builder: (context, state) {
          final startDate = state.uri.queryParameters['startDate'] ?? '';
          final endDate = state.uri.queryParameters['endDate'] ?? '';

          return const AuditCompliancePage();
        },
        routes: [
          GoRoute(
            path: '/audit-compliance-detail',
            name: 'audit-compliance-detail',
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final typeName = state.uri.queryParameters['typeName'] ?? '';
              final startDate = state.uri.queryParameters['startDate'] ?? '';
              final endDate = state.uri.queryParameters['endDate'] ?? '';

              return const AuditComplianceDetailInformationPage();
            },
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
