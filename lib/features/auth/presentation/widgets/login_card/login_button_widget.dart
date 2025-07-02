import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/common/widgets/custom_filled_button_widget.dart';
import 'package:kmk/common/widgets/main_wrapper_widget.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_cubit.dart';
import 'package:kmk/features/auth/presentation/bloc/login_button/login_button_state.dart';

class LoginButtonWidget extends StatelessWidget {
  final TextEditingController userIdController;
  final TextEditingController passwordController;

  const LoginButtonWidget({
    super.key,
    required this.userIdController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: BlocConsumer<LoginButtonCubit, LoginButtonState>(
        listener: (context, state) {
          if (state is LoginValidationSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const MainWrapperWidget(),
              ),
            );
          }
        },
        builder: (context, state) {
          return CustomFilledButtonWidget(
            enabled: state is ButtonEnabled ? true : false,
            title: 'Login',
            onTap: () {
              context.read<LoginButtonCubit>().validate(
                userIdController.text,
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
