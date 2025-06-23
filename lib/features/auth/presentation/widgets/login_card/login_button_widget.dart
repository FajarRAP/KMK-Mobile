import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/common/widgets/custom_filled_button.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_cubit.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_state.dart';

class LoginButtonWidget extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginButtonWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: BlocBuilder<LoginButtonCubit, LoginButtonState>(
        builder: (context, state) {
          return CustomFilledButton(
            enabled: state is ButtonEnabled ? true : false,
            title: 'Login',
            onTap: () {
              context.read<LoginButtonCubit>().validate(
                emailController.text,
                passwordController.text,
              );
              if (state is LoginValidationSuccess) {
                // context.read<LoginBloc>().add(
                //   Login(
                //     data: LoginParams(
                //       email: emailController.text,
                //       password: passwordController.text,
                //     ),
                //   ),
                // );
              } else {}
            },
          );
        },
      ),
    );
  }
}
