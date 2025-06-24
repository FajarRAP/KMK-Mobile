import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:kmk/features/auth/presentation/pages/login_page.dart';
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
    context.read<SplashBloc>().add(Redirect());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) async {
          if (state is SplashInitial) {
            await Future.delayed(const Duration(seconds: 2));
            if (context.mounted) {
              // Navigator.pushReplacement(
              //   context,
              //   MaterialPageRoute(builder: (context) => const LoginPage()),
              // );
            }
          }
        },
        child: const Stack(
          children: [SplashBackgroundWidget(), SplashLogoWidget()],
        ),
      ),
    );
  }
}
