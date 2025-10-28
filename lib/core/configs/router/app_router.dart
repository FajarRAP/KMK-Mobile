import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../common/widgets/main_wrapper_widget.dart';
import '../../../features/auth/presentation/pages/login_page.dart';
import '../../../features/auth/presentation/pages/profile_page.dart';
import '../../../features/customer_promise/presentation/pages/cost_defect_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/cost_defect_page.dart';
import '../../../features/customer_promise/presentation/pages/costing_mi_score_page.dart';
import '../../../features/customer_promise/presentation/pages/first_time_through_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/first_time_through_page.dart';
import '../../../features/customer_promise/presentation/pages/on_time_production_page.dart';
import '../../../features/customer_promise/presentation/pages/sustainability_detail_page.dart';
import '../../../features/customer_promise/presentation/pages/sustainability_page.dart';
import '../../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../../features/health_and_safety/presentation/pages/accidents_detail_page.dart';
import '../../../features/health_and_safety/presentation/pages/accidents_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_compliance_detail_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_compliance_page.dart';
import '../../../features/health_and_safety/presentation/pages/audit_findings_page.dart';
import '../../../features/health_and_safety/presentation/pages/critical_near_miss_detail_page.dart';
import '../../../features/health_and_safety/presentation/pages/critical_near_miss_page.dart';
import '../../../features/manufacturing/presentation/pages/cost_budget_detail_page.dart';
import '../../../features/manufacturing/presentation/pages/cost_budget_page.dart';
import '../../../features/manufacturing/presentation/pages/production_detail_page.dart';
import '../../../features/manufacturing/presentation/pages/production_page.dart';
import '../../../features/manufacturing/presentation/pages/setting_ratio_detail_page.dart';
import '../../../features/manufacturing/presentation/pages/setting_ratio_page.dart';
import '../../../features/notification/presentation/pages/notification_page.dart';
import '../../observers/router_observer.dart';
import '../../presentation/pages/splash_page.dart';

const dashboardRoute = 'dashboard';
const loginRoute = 'login';
const notificationRoute = 'notification';
const profileRoute = 'profile';

// manufacturing domain
const productionRoute = 'manufacturing.production.L1';
const productionDetailRoute = 'manufacturing.production.L2';
const settingRatioRoute = 'manufacturing.setting-ratio.L1';
const settingRatioDetailRoute = 'manufacturing.setting-ratio.L2';
const costBudgetRoute = 'manufacturing.cost-budget.L1';
const costBudgetDetailRoute = 'manufacturing.cost-budget.L2';

// customer promise domain
const firstTimeThroughRoute = 'customer-promise.first-time-through.L1';
const firstTimeThroughDetailRoute = 'customer-promise.first-time-through.L2';
const onTimeProductionRoute = 'customer-promise.on-time-production.L1';
const costOfDefectRoute = 'customer-promise.cost-of-defect.L1';
const costOfDefectDetailRoute = 'customer-promise.cost-of-defect.L2';
const sustainabilityRoute = 'customer-promise.sustainability.L1';
const sustainabilityDetailRoute = 'customer-promise.sustainability.L2';
const costingMiScoreRoute = 'customer-promise.costing-mi-score.L1';

// health and safety domain
const accidentsRoute = 'health-safety.accidents.L1';
const accidentsDetailRoute = 'health-safety.accidents.L2';
const nearMissRoute = 'health-safety.near-miss.L1';
const nearMissDetailRoute = 'health-safety.near-miss.L2';
const auditComplianceRoute = 'health-safety.audit-compliance.L1';
const auditComplianceDetailRoute = 'health-safety.audit-compliance.L2';
const auditFindingsRoute = 'health-safety.audit-findings.L2';

final navigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/splash',
    observers: [RouterObserver()],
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
        builder: (context, state, child) => MainWrapperWidget(child: child),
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
        builder: (context, state) => const CostBudgetPage(),
        routes: [
          GoRoute(
            path: '/cost-budget-detail',
            name: costBudgetDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final category = state.uri.queryParameters['category'] ?? '';
              final startDate = state.uri.queryParameters['startDate'] ?? '';
              final endDate = state.uri.queryParameters['endDate'] ?? '';

              return CostBudgetDetailPage(
                organizationId: orgId,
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
        builder: (context, state) => const OnTimeProductionPage(),
      ),
      GoRoute(
        path: '/cost-of-defect',
        name: costOfDefectRoute,
        builder: (context, state) => const CostDefectPage(),
        routes: [
          GoRoute(
            path: '/cost-of-defect-detail',
            name: costOfDefectDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final type = state.uri.queryParameters['type'] ?? '';

              return CostDefectDetailPage(
                organizationId: orgId,
                type: type,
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
        builder: (context, state) => const CostingMiScorePage(),
      ),

      // Health and Safety Routes
      GoRoute(
        path: '/accidents',
        name: accidentsRoute,
        builder: (context, state) => const AccidentsPage(),
        routes: [
          GoRoute(
            path: '/accidents-detail',
            name: accidentsDetailRoute,
            builder: (context, state) {
              final orgId = state.uri.queryParameters['orgId'] ?? '';
              final location = state.uri.queryParameters['location'] ?? '';

              return AccidentsDetailPage(
                organizationId: orgId,
                location: location,
              );
            },
          ),
        ],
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
            builder: (context, state) => AuditFindingsPage(
              organizationId: '${state.extra}',
            ),
          ),
          GoRoute(
            path: '/audit-compliance-detail',
            name: auditComplianceDetailRoute,
            builder: (context, state) {
              final extras = state.extra as Map<String, String>;
              final organizationId = extras['organizationId'] as String;
              final category = extras['category'] as String;
              final name = extras['name'] as String;

              return AuditComplianceDetailPage(
                organizationId: organizationId,
                category: category,
                name: name,
              );
            },
          ),
        ],
      ),
    ],
  );
}
