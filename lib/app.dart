import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/bloc/theme_mode_switch_cubit.dart';
import 'package:kmk/core/configs/router/app_router.dart';
import 'package:kmk/core/configs/theme/app_theme.dart';
import 'package:kmk/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:kmk/injections.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => injection<ProfileBloc>()),
        BlocProvider(create: (context) => ThemeModeSwitchCubit()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(402, 875),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: MaterialApp.router(
            locale: DevicePreview.locale(context),
            builder: DevicePreview.appBuilder,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            routerConfig: AppRouter.router,
          ),
        ),
      ),
    );
  }
}
