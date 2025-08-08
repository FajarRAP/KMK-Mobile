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

class DashboardParams {
  final String startDate;
  final String endDate;
  final String periodCategory;

  DashboardParams({
    required this.startDate,
    required this.endDate,
    required this.periodCategory,
  });
}

class ThresholdParams {
  final String startDate;
  final String endDate;

  ThresholdParams({required this.startDate, required this.endDate});
}
