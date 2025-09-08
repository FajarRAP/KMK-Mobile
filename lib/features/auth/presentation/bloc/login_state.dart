part of 'login_bloc.dart';

enum LoginStatus { initial, loading, success, failure }

final class LoginState extends Equatable {
  final LoginStatus status;
  final String successMessage;
  final String errorMessage;
  final bool isPasswordVisible;
  final bool isCheckboxChecked;
  final bool isButtonEnabled;

  const LoginState({
    this.status = LoginStatus.initial,
    this.successMessage = '',
    this.errorMessage = '',
    this.isPasswordVisible = false,
    this.isCheckboxChecked = false,
    this.isButtonEnabled = false,
  });

  LoginState copyWith({
    LoginStatus? status,
    String? successMessage,
    String? errorMessage,
    bool? isPasswordVisible,
    bool? isCheckboxChecked,
    bool? isButtonEnabled,
  }) {
    return LoginState(
      status: status ?? this.status,
      successMessage: successMessage ?? this.successMessage,
      errorMessage: errorMessage ?? this.errorMessage,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isCheckboxChecked: isCheckboxChecked ?? this.isCheckboxChecked,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
    );
  }

  @override
  List<Object?> get props => [
    status,
    successMessage,
    errorMessage,
    isPasswordVisible,
    isCheckboxChecked,
    isButtonEnabled,
  ];
}
