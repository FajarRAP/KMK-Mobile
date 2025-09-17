import 'dart:developer';

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/custom_filled_button_widget.dart';
import '../../../../common/widgets/custom_form_field_widget.dart';
import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/params/params.dart';
import '../bloc/login_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userIdController =
      TextEditingController(text: const String.fromEnvironment('username'));
  final passwordController =
      TextEditingController(text: const String.fromEnvironment('password'));
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    userIdController.addListener(onFieldChanged);
    passwordController.addListener(onFieldChanged);
  }

  @override
  Future<void> dispose() async {
    userIdController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void onFieldChanged() {
    context.read<LoginBloc>().add(
          LoginCheckLoginFormField(
              userIdController.text, passwordController.text),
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
          SvgPicture.asset(AppVectors.loginLogo),
          const SizedBox(height: 18),
          const Text(
            'Hello! Login to your KMK account',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Container(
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
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  buildUserIdField(),
                  const SizedBox(height: 15),
                  buildPasswordField(),
                  const SizedBox(height: 20),
                  buildRememberMeCheckbox(),
                  const SizedBox(height: 20),
                  buildLoginButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildUserIdField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: CustomFormFieldWidget(
        controller: userIdController,
        title: 'User ID',
        hintText: 'Enter your user ID',
        validator: (userId) {
          if (userId == null || userId.trim().isEmpty) {
            return 'Please enter your user id';
          }
          return null;
        },
      ),
    );
  }

  Widget buildPasswordField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          return CustomFormFieldWidget(
            controller: passwordController,
            title: 'Password',
            hintText: 'Enter your password',
            obscureText: !state.isPasswordVisible,
            suffixIcon: IconButton(
              onPressed: () {
                context.read<LoginBloc>().add(LoginTogglePasswordVisibility());
              },
              icon: Icon(
                Icons.visibility_off,
                color: state.isPasswordVisible
                    ? AppColors.borderColor
                    : AppColors.blackColor,
              ),
            ),
            validator: (password) {
              if (password == null || password.trim().isEmpty) {
                return 'Please enter your password';
              }
              return null;
            },
          );
        },
      ),
    );
  }

  Widget buildRememberMeCheckbox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          return CheckboxListTile(
            value: const String.fromEnvironment('username') == ""
                ? state.isCheckboxChecked
                : true,
            onChanged: (value) {
              context.read<LoginBloc>().add(LoginToggleCheckBoxValue());
            },
            title: const Text(
              'Remember me',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            side: const BorderSide(
              color: AppColors.enabledCheckboxColor,
              width: 2.2,
            ),
            activeColor: AppColors.focusedColor,
            splashRadius: 0,
            dense: true,
            visualDensity: VisualDensity.compact,
            contentPadding: EdgeInsets.zero,
          );
        },
      ),
    );
  }

  Widget buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: BlocConsumer<LoginBloc, LoginState>(
        listenWhen: (previous, current) {
          return previous.status != LoginStatus.failure;
        },
        listener: (context, state) {
          log('login status: ${state.status}');
          if (state.status == LoginStatus.success) {
            context.goNamed('dashboard');
          } else if (state.status == LoginStatus.failure) {
            Flushbar(
              margin: const EdgeInsets.all(8),
              borderRadius: BorderRadius.circular(8),
              flushbarPosition: FlushbarPosition.TOP,
              icon: SvgPicture.asset(AppVectors.alertIcon),
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 0, 14.h),
              backgroundColor: AppColors.notifErrorColor,
              titleText: Text(
                'Login Failure',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
              ),
              messageText: Text(
                state.errorMessage,
                style: TextStyle(
                  color: AppColors.neutral100KMKColor,
                  fontSize: 12.sp,
                  letterSpacing: -0.03,
                ),
              ),
              duration: const Duration(seconds: 2),
            ).show(context);
          }
        },
        builder: (context, state) {
          return CustomFilledButtonWidget(
            enabled: state.isButtonEnabled,
            title: 'Login',
            isLoading: state.status == LoginStatus.loading ||
                state.status == LoginStatus.success,
            onTap: () {
              FocusScope.of(context).unfocus();
              final isValidated = _formKey.currentState!.validate();
              if (isValidated) {
                final loginParams = LoginParams(
                  userId: userIdController.text,
                  password: passwordController.text,
                  rememberMe: state.isCheckboxChecked,
                );
                log(
                  'loginParams --> userId: ${loginParams.userId}, password: ${loginParams.password}, rememberMe: ${loginParams.rememberMe}',
                );
                context.read<LoginBloc>().add(LoginButtonPressed(loginParams));
              }
            },
          );
        },
      ),
    );
  }
}
