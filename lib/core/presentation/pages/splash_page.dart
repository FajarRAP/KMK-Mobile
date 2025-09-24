import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../configs/constants/constants.dart';
import '../../configs/router/app_router.dart';
import '../../../features/auth/presentation/bloc/auth_bloc.dart';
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
    getPackageInfo();
  }

  Future<void> getPackageInfo() async =>
      packageInfo = await PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        bloc: context.read<AuthBloc>()
          ..add(const GetUserEvent())
          ..add(const CheckRememberMeEvent()),
        listener: (context, state) {
          if (state is IsRemembered) {
            return context.goNamed(dashboardRoute);
          }

          if (state is IsNotRemembered) {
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
