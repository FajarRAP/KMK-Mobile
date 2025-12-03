class ConverterUtil {
  static double convertPercetageStringToDouble(String percentage) {
    return double.parse(percentage.replaceAll('%', '')) / 100;
  }

  static String toTitleCase(String text) {
    return text
        .toLowerCase()
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }
}
