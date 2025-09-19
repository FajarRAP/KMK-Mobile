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

  /// Cost defect
  static const concpByOrganization = '$_baseUrl/concp/getDataByOrg';
  static const concpDetails = '$_baseUrl/concp/getDataDetails';
  static const concpHfpaPassRate = '$_baseUrl/concp/getDataQCDetection';
  static const concpQcAccuracy = '$_baseUrl/cconcp/getDataQCAccuracy';

  /// Fotp
  static const fotpByOrg = '$_baseUrl/fotp/getDataByOrg';
}

const apiUrl = String.fromEnvironment('API_URL');
