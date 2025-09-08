class AccessCredentialsEntity {
  final bool production;
  final bool settingRatio;
  final bool fotp;
  final bool ftt;
  final bool concp;
  final bool sustainability;
  final bool miScore;
  final bool accidents;
  final bool nearmiss;
  final bool compliance;
  final bool costBudget;

  const AccessCredentialsEntity({
    required this.production,
    required this.settingRatio,
    required this.fotp,
    required this.ftt,
    required this.concp,
    required this.sustainability,
    required this.miScore,
    required this.accidents,
    required this.nearmiss,
    required this.compliance,
    required this.costBudget,
  });
}
