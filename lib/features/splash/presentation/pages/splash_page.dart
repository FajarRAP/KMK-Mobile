import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:kmk/features/splash/presentation/widgets/splash_background_widget.dart';
import 'package:kmk/features/splash/presentation/widgets/splash_logo_widget.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    context.read<SplashBloc>().add(SplashRefreshAccessCredentials());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashAccessCredentialsRefreshed) {
            context.goNamed('dashboard');
          } else {
            context.goNamed('login');
          }
        },
        child: const Stack(
          children: [SplashBackgroundWidget(), SplashLogoWidget()],
        ),
      ),
    );
  }
}
