import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/auth/presentation/widgets/login_card/email_field_widget.dart';
import 'package:kmk/features/auth/presentation/widgets/login_card/login_button_widget.dart';
import 'package:kmk/features/auth/presentation/widgets/login_card/password_field_widget.dart';
import 'package:kmk/features/auth/presentation/widgets/login_card/remember_me_checkbox_widget.dart';

class LoginCardWidget extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginCardWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            blurRadius: 80,
            color: AppColors.shadowColor.withValues(alpha: 0.07),
          ),
        ],
      ),
      child: Column(
        children: [
          EmailFieldWidget(emailController: emailController),
          const SizedBox(height: 15),
          PasswordFieldWidget(passwordController: passwordController),
          const SizedBox(height: 20),
          const RememberMeCheckboxWidget(),
          const SizedBox(height: 20),
          LoginButtonWidget(
            emailController: emailController,
            passwordController: passwordController,
          ),
        ],
      ),
    );
  }
}
