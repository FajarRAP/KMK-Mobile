import '../../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import 'accidents_detail_model.dart';

class AccidentsSummaryModel extends AccidentsSummaryEntity {
  AccidentsSummaryModel({
    required super.medium,
    required super.serious,
    required super.fatality,
    required super.details,
  });

  factory AccidentsSummaryModel.fromJson(Map<String, dynamic> json) {
    return AccidentsSummaryModel(
      medium: json['medium'] as int? ?? 0,
      serious: json['serious'] as int? ?? 0,
      fatality: json['fatality'] as int? ?? 0,
      details: (json['details'] as List<dynamic>?)
              ?.map((e) => AccidentsDetailModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}
