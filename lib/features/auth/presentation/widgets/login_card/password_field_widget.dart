import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kmk/common/widgets/custom_form_field_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/auth/presentation/bloc/show_password/show_password_cubit.dart';

class PasswordFieldWidget extends StatelessWidget {
  final TextEditingController passwordController;

  const PasswordFieldWidget({super.key, required this.passwordController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: BlocBuilder<ShowPasswordButtonCubit, bool>(
        builder: (context, obscureText) {
          return CustomFormFieldWidget(
            controller: passwordController,
            title: 'Password',
            hintText: 'Enter your password',
            obscureText: obscureText,
            suffixIcon: IconButton(
              onPressed: () {
                context.read<ShowPasswordButtonCubit>().updateObscureText(
                  !obscureText,
                );
              },
              icon: Icon(
                Icons.visibility_off,
                color: obscureText
                    ? AppColors.blackColor
                    : AppColors.enabledColor,
              ),
            ),
          );
        },
      ),
    );
  }
}
