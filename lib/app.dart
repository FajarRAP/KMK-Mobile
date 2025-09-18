import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'common/bloc/theme_mode_switch_cubit.dart';
import 'core/configs/router/app_router.dart';
import 'core/configs/theme/app_theme.dart';
import 'core/di/injections.dart';
import 'features/customer_promise/presentation/bloc/customer_promise_bloc.dart';
import 'features/health_and_safety/presentation/bloc/health_safety_bloc.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeModeSwitchCubit()),
        BlocProvider(create: (context) => injection.get<CustomerPromiseBloc>()),
        BlocProvider(create: (context) => injection.get<HealthSafetyBloc>()),
        BlocProvider(create: (context) => injection.get<ProfileBloc>()),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<CustomerPromiseBloc, CustomerPromiseState>(
            listener: (context, state) {
              if (state is TokenExpiredCustomerPromiseState) {
                context.goNamed('login');
              }
            },
          ),
          BlocListener<HealthSafetyBloc, HealthSafetyState>(
            listener: (context, state) {
              if (state is TokenExpiredHealthSafetyState) {
                context.goNamed('login');
              }
            },
          ),
        ],
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: MaterialApp.router(
            builder: DevicePreview.appBuilder,
            debugShowCheckedModeBanner: false,
            locale: DevicePreview.locale(context),
            routerConfig: AppRouter.router,
            theme: AppTheme.lightTheme,
          ),
        ),
      ),
    );
  }
}
