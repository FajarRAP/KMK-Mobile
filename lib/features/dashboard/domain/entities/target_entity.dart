enum TargetName {
  production,
  settingRatio,
  spkAccuracy,
  labor,
  material,
  overhead,
  ftt,
  fotp,
  costOvertime,
  concp,
  sustainability,
  accidentsMedium,
  accidentsSerious,
  accidentsFatality,
  nearmiss,
  auditComply,
  selfAssesment,
  majorFindings,
  undefined,
}

enum IndexRate { over, under }

class TargetEntity {
  final String rate;
  final String result;
  final String target;
  final String lastResult;
  // final TresholdColor? color;
  final IndexRate? indexRate;

  TargetEntity({
    required this.rate,
    required this.result,
    required this.target,
    required this.lastResult,
    // this.color,
    this.indexRate,
  });

  TargetEntity copyWith({
    String? rate,
    String? result,
    String? target,
    String? lastResult,
    // TresholdColor? color,
    IndexRate? indexRate,
  }) {
    return TargetEntity(
      rate: rate ?? this.rate,
      result: result ?? this.result,
      target: target ?? this.target,
      lastResult: lastResult ?? this.lastResult,
      // color: color ?? this.color,
      indexRate: indexRate ?? this.indexRate,
    );
  }
}
