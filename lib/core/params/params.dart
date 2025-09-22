// ignore_for_file: public_member_api_docs, sort_constructors_first

class NoParams {}

class BaseParams {
  const BaseParams({
    required this.organizationId,
    required this.startDate,
    required this.endDate,
  });

  final String organizationId;
  final DateTime startDate;
  final DateTime endDate;
}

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
  final String? accessToken;
  final String orgId;
  final String startDate;
  final String endDate;
  final String category;
  final String? thresholdName;

  ThresholdParams({
    this.accessToken,
    required this.orgId,
    required this.startDate,
    required this.endDate,
    required this.category,
    this.thresholdName,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orgId': orgId,
      'startDate': startDate,
      'endDate': endDate,
      'category': category,
    };
  }
}

class GetDataByOrganizationParams {
  final String? accessToken;
  final String orgId;
  final String startDate;
  final String endDate;

  GetDataByOrganizationParams({
    this.accessToken,
    required this.orgId,
    required this.startDate,
    required this.endDate,
  });

  Map<String, dynamic> toMap() => {
        // 'accessToken': accessToken,
        'orgId': orgId,
        'startDate': startDate,
        'endDate': endDate,
      };
}
