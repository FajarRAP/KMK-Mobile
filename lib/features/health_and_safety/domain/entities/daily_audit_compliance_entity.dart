class DailyAuditComplianceEntity {
  const DailyAuditComplianceEntity({
    required this.category,
    required this.target,
    required this.result,
    required this.achievement,
  });

  final String category;
  final String target;
  final String result;
  final String achievement;
}
