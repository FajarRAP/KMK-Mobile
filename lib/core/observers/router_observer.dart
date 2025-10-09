import 'dart:developer';

import 'package:flutter/material.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/customer_promise/cost_defect/presentation/bloc/cost_defect_bloc.dart';
import '../../features/customer_promise/costing_mi_score/presentation/bloc/costing_mi_score_bloc.dart';
import '../../features/customer_promise/presentation/bloc/customer_promise_bloc.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../features/health_and_safety/presentation/bloc/health_safety_bloc.dart';
import '../../features/manufacturing/presentation/bloc/manufacturing_bloc.dart';
import '../di/injections.dart';
import '../presentation/blocs/date_filter/date_filter_bloc.dart';

class RouterObserver extends NavigatorObserver {
  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);

    log('Navigated to ${route.settings.name} from ${previousRoute?.settings.name}');
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);

    log('Navigated back to ${previousRoute?.settings.name} from ${route.settings.name}');

    final routeName = route.settings.name ?? '';

    if (routeName.isEmpty || routeName.contains('flushbar')) {
      return;
    }

    final [feature, name, level] = routeName.split('.');

    final dateFilterBloc = injection<DateFilterBloc>();
    final dashboardBloc = injection<DashboardBloc>();
    final manufacturingBloc = injection<ManufacturingBloc>();
    final customerPromiseBloc = injection<CustomerPromiseBloc>();
    final healthSafetyBloc = injection<HealthSafetyBloc>();

    switch (feature) {
      case 'manufacturing':
        switch (name) {
          case 'production':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                manufacturingBloc
                  ..add(
                    GetProductionByOrganizationEvent(
                      organizationId: 'K1',
                      startDate: dateFilterBloc.startDate,
                      endDate: dateFilterBloc.endDate,
                    ),
                  )
                  ..add(
                    GetProductionByOrganizationEvent(
                      organizationId: 'K6',
                      startDate: dateFilterBloc.startDate,
                      endDate: dateFilterBloc.endDate,
                    ),
                  );
                break;
            }
            break;
          case 'setting-ratio':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                manufacturingBloc
                  ..add(
                    GetSettingRatioByOrganizationEvent(
                      organizationId: 'K1',
                      startDate: dateFilterBloc.startDate,
                      endDate: dateFilterBloc.endDate,
                    ),
                  )
                  ..add(
                    GetSettingRatioByOrganizationEvent(
                      organizationId: 'K6',
                      startDate: dateFilterBloc.startDate,
                      endDate: dateFilterBloc.endDate,
                    ),
                  );
                break;
            }
            break;
          case 'cost-budget':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                manufacturingBloc
                  ..add(
                    GetCostBudgetByOrganizationEvent(
                      startDate: dateFilterBloc.startDate,
                      endDate: dateFilterBloc.endDate,
                    ),
                  );
                break;
            }
            break;
        }
        break;
      case 'customer-promise':
        switch (name) {
          case 'first-time-through':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                customerPromiseBloc.add(
                  FetchFirstTimeThroughEvent(
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                  ),
                );
                break;
            }
            break;
          case 'on-time-production':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
            }
            break;
          case 'cost-of-defect':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                injection<CostDefectBloc>().add(
                  GetConcpByOrg(
                    startDate: dateFilterBloc.startDate.toString(),
                    endDate: dateFilterBloc.endDate.toString(),
                  ),
                );
                break;
            }
            break;
          case 'sustainability':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                injection<CustomerPromiseBloc>().add(
                  FetchSustainabilityEvent(
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                  ),
                );
                break;
            }
            break;
          case 'costing-mi-score':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                injection<CostingMiScoreBloc>().add(
                  GetDataMiScore(
                    user: injection<AuthBloc>().user,
                    startDate: dateFilterBloc.startDate.toString(),
                    endDate: dateFilterBloc.endDate.toString(),
                  ),
                );
                break;
            }
            break;
        }
        break;
      case 'health-safety':
        switch (name) {
          case 'accidents':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                injection<CostingMiScoreBloc>().add(
                  GetDataMiScore(
                    user: injection<AuthBloc>().user,
                    startDate: dateFilterBloc.startDate.toString(),
                    endDate: dateFilterBloc.endDate.toString(),
                  ),
                );
                break;
            }
            break;
          case 'near-miss':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
              case 'L2':
                injection<CostingMiScoreBloc>().add(
                  GetDataMiScore(
                    user: injection<AuthBloc>().user,
                    startDate: dateFilterBloc.startDate.toString(),
                    endDate: dateFilterBloc.endDate.toString(),
                  ),
                );
                break;
            }
            break;
          case 'audit-compliance':
            switch (level) {
              case 'L1':
                dashboardBloc.add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
                break;
            }
            break;
          case 'audit-findings':
            switch (level) {
              case 'L2':
                healthSafetyBloc.add(
                  FetchAuditComplianceEvent(
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                  ),
                );
                break;
            }
            break;
        }
        break;
    }
  }

  @override
  void didRemove(Route route, Route? previousRoute) {
    super.didRemove(route, previousRoute);

    log('Removed ${route.settings.name} from ${previousRoute?.settings.name}');
  }
}
