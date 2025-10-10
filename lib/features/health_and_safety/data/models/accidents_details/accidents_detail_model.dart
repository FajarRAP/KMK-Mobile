import '../../../domain/entities/accidents_details/accidents_detail_entity.dart';

class AccidentsDetailModel extends AccidentsDetailEntity {
  AccidentsDetailModel({
    required super.no,
    required super.caseId,
    required super.occuredDate,
    required super.caseDescription,
    required super.location,
    required super.type,
    required super.personInvolve,
    required super.status,
    required super.updates,
  });

  factory AccidentsDetailModel.fromJson(Map<String, dynamic> json) {
    return AccidentsDetailModel(
      no: json['no'] as int? ?? 0,
      caseId: json['caseId'] as int? ?? 0,
      occuredDate: json['occuredDate'] as String? ?? '',
      caseDescription: json['caseDescription'] as String? ?? '',
      location: json['location'] as String? ?? '',
      type: json['type'] as String? ?? '',
      personInvolve: json['lopersonInvolvecation'] as String? ?? '',
      status: json['status'] as String? ?? '',
      updates: json['updates'] as String? ?? '',
    );
  }
}
