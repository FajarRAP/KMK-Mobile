class ConverterUtil {
  static double convertPercetageStringToDouble(String percentage) {
    return double.parse(percentage.replaceAll('%', '')) / 100;
  }
}
