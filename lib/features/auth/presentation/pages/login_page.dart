import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/custom_form_field_widget.dart';
import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/login_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final AuthBloc _authBloc;
  late final TextEditingController _userIdController;
  late final TextEditingController _passwordController;
  late final GlobalKey<FormState> _formKey;
  var _isObscure = true;
  var _isChecked = false;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
    _userIdController = TextEditingController(
      text: const String.fromEnvironment('username'),
    );
    _passwordController = TextEditingController(
      text: const String.fromEnvironment('password'),
    );
    _isChecked = const String.fromEnvironment('username').isNotEmpty;
    _formKey = GlobalKey<FormState>();
  }

  @override
  Future<void> dispose() async {
    _userIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: context.colors.loginBackground,
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shrinkWrap: true,
          children: [
            const SizedBox(height: 100),
            SvgPicture.asset(AppVectors.loginLogo),
            const SizedBox(height: 18),
            Text(
              'Hello! Login to your KMK account',
              style: TextStyle(
                color: context.colors.resultTextColor,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: context.colors.cardColor,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildUserIdField(),
                    const SizedBox(height: 15),
                    buildPasswordField(),
                    const SizedBox(height: 15),
                    buildRememberMeCheckbox(),
                    const SizedBox(height: 20),
                    buildLoginButton(),
                    const SizedBox(height: 40),
                    buildVersionApp(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildVersionApp() {
    return Align(
      alignment: Alignment.center,
      child: Text(
        'Version ${packageInfo.version}',
        style: const TextStyle(fontSize: 12, color: AppColors.softGreyColor),
      ),
    );
  }

  Widget buildUserIdField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: CustomFormFieldWidget(
        onChanged: (value) => setState(() {}),
        controller: _userIdController,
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
      child: CustomFormFieldWidget(
        onChanged: (value) => setState(() {}),
        controller: _passwordController,
        title: 'Password',
        hintText: 'Enter your password',
        obscureText: _isObscure,
        suffixIcon: IconButton(
          onPressed: () => setState(() => _isObscure = !_isObscure),
          icon: Icon(
            Icons.visibility_off,
            color: !_isObscure
                ? context.colors.unobscuredColor
                : context.colors.obscuredColor,
          ),
        ),
        validator: (password) {
          if (password == null || password.trim().isEmpty) {
            return 'Please enter your password';
          }
          return null;
        },
      ),
    );
  }

  Widget buildRememberMeCheckbox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        children: [
          Checkbox(
            value: _isChecked,
            onChanged: (value) => setState(() => _isChecked = value ?? false),
            visualDensity: VisualDensity.compact,
          ),
          Text(
            'Remember me',
            style: TextStyle(
              color: context.colors.resultTextColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoginError) {
            dangerFlushbar(state.failure.message).show(context);
          }

          if (state is LoginLoaded) {
            context.goNamed(dashboardRoute);
          }
        },
        builder: (context, state) {
          final onTap = switch (state) {
            LoginLoading() => null,
            _ => () {
              FocusScope.of(context).unfocus();
              if (!_formKey.currentState!.validate()) return;

              _authBloc.add(
                LoginEvent(
                  userId: _userIdController.text,
                  password: _passwordController.text,
                  rememberMe: _isChecked,
                ),
              );
            },
          };

          return LoginButton(
            isEnabled:
                _userIdController.text.isNotEmpty &&
                _passwordController.text.isNotEmpty,
            isLoading: state is LoginLoading,
            onTap:
                _userIdController.text.isEmpty ||
                    _passwordController.text.isEmpty
                ? null
                : onTap,
            title: 'Login',
          );
        },
      ),
    );
  }
}
