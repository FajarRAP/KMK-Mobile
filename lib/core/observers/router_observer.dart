import 'dart:developer';

import 'package:flutter/material.dart';

import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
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

    final [feature, name, level] = (route.settings.name?.split('.').length ?? 0) < 3? 
        ['unknown', 'unknown', 'unknown'] : route.settings.name!.split('.');
    final dateFilterBloc = injection<DateFilterBloc>();

    switch (feature) {
      case 'manufacturing':
        final manufacturingBloc = injection<ManufacturingBloc>();

        switch (name) {
          case 'production':
            switch (level) {
              case 'L1':
                injection<DashboardBloc>().add(
                  FetchDashboardSummariesMapEvent(
                    organizationId: 'KMK',
                    startDate: dateFilterBloc.startDate,
                    endDate: dateFilterBloc.endDate,
                    periodCategory: 'WEEKLY',
                  ),
                );
            }
            break;
          case 'setting-ratio':
            break;
          case 'cost-budget':
            break;
        }
        break;
      case 'customer-promise':
        switch (name) {
          case 'first-time-through':
            break;
          case 'on-time-production':
            break;
          case 'cost-of-defect':
            break;
          case 'sustainability':
            break;
          case 'costing-mi-score':
            break;
        }
        break;
      case 'health-safety':
        switch (name) {
          case 'accidents':
            break;
          case 'near-miss':
            break;
          case 'audit-compliance':
            break;
          case 'audit-findings':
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
