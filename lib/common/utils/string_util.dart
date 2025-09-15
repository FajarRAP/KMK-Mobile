class StringUtil {
  static bool checkMinus(String value) {
    return value.trim().startsWith('-') ? true : false;
  }

  static String parsePercentage(String value) {
    return value.trim().startsWith('-') ? value : 'Y';
  }

  static String parseFTTNavigation({
    required String category,
    required String dataType,
  }) {
    if (category.contains('FTT')) {
      if (dataType.contains('FG')) {
        return 'FINISHING;${dataType.split('FG ').last}';
      }

      return 'FINISHING;$dataType';
    }

    if (category.contains('Bottom')) {
      return 'BOTTOM;$dataType';
    }

    return 'Unordinary Case';
  }
}
