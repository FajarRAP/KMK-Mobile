import 'package:intl/intl.dart';

import '../../core/shared/shared_methods.dart';

class NumberUtil {
  static final _formatter = NumberFormat('#,##0.###', 'en_US');

  /// Format numbers with thousands separator (example: 1519479 → “1,519,479”)
  static String formatWithThousandsAndDecimal(String numberStr) {
    final cleaned = numberStr.replaceAll(',', '.');
    final value = double.tryParse(cleaned) ?? 0;
    return _formatter.format(value);
  }

  /// Calculate percent of result and target, 2 decimal places followed by % sign
  /// (example: 1519479, 1534282 → '99.04%')
  static String calculatePercentage(String resultStr, String targetStr) {
    final result = resultStr.toDouble;
    final target = targetStr.toDouble;

    if (target == 0) return '0%';

    final percentage = (result / target) * 100;

    return '${percentage.toStringAsFixed(2)}%';
  }

  static String calculateDays(String resultStr, String targetStr) {
    final result = resultStr.toDouble;
    final target = targetStr.toDouble;

    if (target == 0) return '0 Days';

    final days = result / target;

    return '${days.toStringAsFixed(1)} Days';
  }

  static double calculateDecimalRatio(String resultStr, String targetStr) {
    final result = double.tryParse(resultStr) ?? 0;
    final target = double.tryParse(targetStr) ?? 0;

    if (target == 0) return 0;

    return result / target;
  }

  static int convertStringToInt(String value) {
    return int.tryParse(value) ?? 0;
  }

  static double convertStringToDouble(String value) {
    return double.tryParse(value) ?? 0;
  }
}
