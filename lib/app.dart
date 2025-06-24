import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/configs/theme/app_theme.dart';
import 'package:kmk/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:kmk/features/splash/presentation/pages/splash_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SplashBloc()),
        // BlocProvider(create: (context) => ShowPasswordButtonCubit()),
        // BlocProvider(create: (context) => RememberMeCubit()),
        // BlocProvider(create: (context) => LoginButtonCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashPage(),
      ),
    );
  }
}
