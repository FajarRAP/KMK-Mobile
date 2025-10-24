import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../configs/constants/constants.dart';
import '../../configs/router/app_router.dart';
import '../blocs/theme/theme_bloc.dart';
import '../widgets/splash_background_widget.dart';
import '../widgets/splash_logo_widget.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>()..add(const CheckAuthEvent());
    context.read<ThemeBloc>()..add(GetThemeModeEvent());
    getPackageInfo();
  }

  Future<void> getPackageInfo() async =>
      packageInfo = await PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) async {
          if (state is Authenticated) {
            await Future.delayed(const Duration(seconds: 1));
            return context.goNamed(dashboardRoute);
          }

          if (state is Unauthenticated) {
            await Future.delayed(const Duration(seconds: 1));
            return context.goNamed(loginRoute);
          }
        },
        child: const Stack(
          children: [
            SplashBackgroundWidget(),
            SplashLogoWidget(),
          ],
        ),
      ),
    );
  }
}
