import 'package:kmk/core/enums/enums.dart';

class SettingRatioLineEntity {
  final String line;
  final String rate;
  final double result;
  final double plan;
  final ThresholdColor? color;

  SettingRatioLineEntity({
    required this.line,
    required this.rate,
    required this.result,
    required this.plan,
    this.color,
  });

  SettingRatioLineEntity copyWith({
    String? line,
    String? rate,
    double? result,
    double? plan,
    ThresholdColor? color,
  }) {
    return SettingRatioLineEntity(
      line: line ?? this.line,
      rate: rate ?? this.rate,
      result: result ?? this.result,
      plan: plan ?? this.plan,
      color: color ?? this.color,
    );
  }
}
