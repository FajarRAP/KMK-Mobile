import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/bloc/theme_mode_switch_cubit.dart';
import 'core/configs/router/app_router.dart';
import 'core/di/injections.dart';
import 'core/presentation/blocs/date_filter/date_filter_bloc.dart';
import 'core/presentation/blocs/network_info/network_info_cubit.dart';
import 'core/presentation/blocs/theme/theme_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/customer_promise/cost_defect/presentation/bloc/cost_defect_bloc.dart';
import 'features/customer_promise/costing_mi_score/presentation/bloc/costing_mi_score_bloc.dart';
import 'features/customer_promise/on_time_production/presentation/bloc/fotp_bloc.dart';
import 'features/customer_promise/presentation/bloc/customer_promise_bloc.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'features/health_and_safety/accidents/presentation/bloc/accidents_bloc.dart';
import 'features/health_and_safety/presentation/bloc/health_safety_bloc.dart';
import 'features/manufacturing/presentation/bloc/manufacturing_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeModeSwitchCubit()),
        BlocProvider(create: (context) => ThemeBloc()),
        BlocProvider(create: (context) => injection<NetworkInfoCubit>()),
        BlocProvider(create: (context) => injection<AuthBloc>()),
        BlocProvider(create: (context) => injection<DashboardBloc>()),
        BlocProvider(create: (context) => injection<ManufacturingBloc>()),
        BlocProvider(create: (context) => injection<CustomerPromiseBloc>()),
        BlocProvider(create: (context) => injection<HealthSafetyBloc>()),
        BlocProvider(create: (context) => injection<DateFilterBloc>()),
        // Not Yet Merged Features
        // Manufacturing
        // Customer Promise
        BlocProvider(create: (context) => injection<CostDefectBloc>()),
        // Customer Promise
        BlocProvider(create: (context) => injection<FotpBloc>()),
        // Customer Promise
        BlocProvider(create: (context) => injection<CostingMiScoreBloc>()),
        // Health & Safety
        BlocProvider(create: (context) => injection<AccidentsBloc>()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeData>(
        builder: (context, theme) {
          return GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: MaterialApp.router(
              builder: DevicePreview.appBuilder,
              debugShowCheckedModeBanner: false,
              locale: DevicePreview.locale(context),
              routerConfig: AppRouter.router,
              theme: theme,
            ),
          );
        },
      ),
    );
  }
}
