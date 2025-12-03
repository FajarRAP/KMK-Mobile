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
    final upperDataType = dataType.toUpperCase();

    if (category.contains('FTT')) {
      if (upperDataType.contains('FG')) {
        return 'FINISHING;${upperDataType.split('FG ').last};$dataType';
      }

      return 'FINISHING;$upperDataType;$dataType';
    }

    if (category.contains('Bottom')) {
      if (upperDataType.contains('BOTTOM')) {
        return 'BOTTOM;${upperDataType.split('BOTTOM ').last};$dataType';
      }

      return 'BOTTOM;$upperDataType;$dataType';
    }

    return 'Unordinary Case';
  }
}
