import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/bloc/bottom_nav_cubit.dart';
import 'package:kmk/common/bloc/theme_mode_switch_cubit.dart';
import 'package:kmk/core/configs/theme/app_theme.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_cubit.dart';
import 'package:kmk/features/auth/presentation/bloc/remember_me/remember_me_cubit.dart';
import 'package:kmk/features/auth/presentation/bloc/show_password/show_password_cubit.dart';
import 'package:kmk/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:kmk/features/splash/presentation/pages/splash_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SplashBloc()),
        BlocProvider(create: (context) => ShowPasswordButtonCubit()),
        BlocProvider(create: (context) => RememberMeCubit()),
        BlocProvider(create: (context) => LoginButtonCubit()),
        BlocProvider(create: (context) => BottomNavCubit()),
        BlocProvider(create: (context) => ThemeModeSwitchCubit()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(402, 875),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => MaterialApp(
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: child,
        ),
        child: const SplashPage(),
      ),
    );
  }
}
