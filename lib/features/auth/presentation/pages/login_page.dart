import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_cubit.dart';
import 'package:kmk/features/auth/presentation/widgets/login_card_widget.dart';
import 'package:kmk/features/auth/presentation/widgets/login_logo_and_title_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController(text: '');
  final passwordController = TextEditingController(text: '');

  @override
  void initState() {
    super.initState();
    emailController.addListener(onFieldChanged);
    passwordController.addListener(onFieldChanged);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void onFieldChanged() {
    context.read<LoginButtonCubit>().checkFields(
      emailController.text,
      passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        children: [
          const SizedBox(height: 100),
          const LoginLogoAndTitleWidget(),
          const SizedBox(height: 32),
          LoginCardWidget(
            emailController: emailController,
            passwordController: passwordController,
          ),
        ],
      ),
    );
  }
}
