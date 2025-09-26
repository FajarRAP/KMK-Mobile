import '../../../domain/entities/near_miss_details/near_miss_detail_entity.dart';

class NearMissDetailModel extends NearMissDetailEntity {
  NearMissDetailModel({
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

  factory NearMissDetailModel.fromJson(Map<String, dynamic> json) {
    return NearMissDetailModel(
      no: json['no'] as int,
      caseId: json['caseId'] as int,
      occuredDate: json['occuredDate'] as String,
      caseDescription: json['caseDescription'] as String,
      location: json['location'] as String,
      type: json['type'] as String,
      personInvolve: json['personInvolve'] as String,
      status: json['status'] as String,
      updates: json['updates'] as String,
    );
  }

  NearMissDetailEntity toEntity() {
    return NearMissDetailEntity(
      no: no,
      caseId: caseId,
      occuredDate: occuredDate,
      caseDescription: caseDescription,
      location: location,
      type: type,
      personInvolve: personInvolve,
      status: status,
      updates: updates,
    );
  }
}
