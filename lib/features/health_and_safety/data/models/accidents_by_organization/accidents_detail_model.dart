import '../../../domain/entities/accidents_by_organization/accidents_detail_entity.dart';

class AccidentsDetailModel extends AccidentsDetailEntity {
  AccidentsDetailModel({
    required super.location,
    required super.medium,
    required super.serious,
    required super.fatality,
  });

  factory AccidentsDetailModel.fromJson(Map<String, dynamic> json) {
    return AccidentsDetailModel(
      location: json['location'] as String? ?? '',
      medium: json['medium'] as int? ?? 0,
      serious: json['serious'] as int? ?? 0,
      fatality: json['fatality'] as int? ?? 0,
    );
  }
}
