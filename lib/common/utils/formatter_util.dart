import 'package:intl/intl.dart';

class FormatterUtil {
  static String formatNumberToString(double value) {
    return NumberFormat('#,###').format(value);
  }
}
