class NoParams {}

class LoginParams {
  final String userId;
  final String password;
  final bool rememberMe;

  LoginParams({
    required this.userId,
    required this.password,
    required this.rememberMe,
  });
}
