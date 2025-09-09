class ApiEndpoints {
  static const _baseUrl = 'https://api.kmk.co.id/api';

  /// Threshold
  static const thresholdSettings = '$_baseUrl/basic/threshold';

  /// Login
  static const login = '$_baseUrl/login';

  /// Sustainability
  static const sustainabilityByOrganization =
      '$_baseUrl/sustainability/getDataByOrg';

  /// Costing mi score
  static const costingMiScoreByOrganization =
      '$_baseUrl/costing/getDataMIScore';
}

const apiUrl = String.fromEnvironment('API_URL');
