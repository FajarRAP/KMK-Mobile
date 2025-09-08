class StringUtil {
  static bool checkMinus(String value) {
    return value.trim().startsWith('-') ? true : false;
  }

  static String parsePercentage(String value) {
    return value.trim().startsWith('-') ? value : 'Y';
  }
}
