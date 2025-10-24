import 'package:hive_ce/hive.dart';

import '../../../domain/entities/accidents_by_organization/accidents_summary_entity.dart';
import 'accidents_detail_model.dart';

class AccidentsSummaryModel extends AccidentsSummaryEntity
    with HiveObjectMixin {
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

  factory AccidentsSummaryModel.fromEntity(AccidentsSummaryEntity entity) {
    return AccidentsSummaryModel(
      medium: entity.medium,
      serious: entity.serious,
      fatality: entity.fatality,
      details: entity.details.map(AccidentsDetailModel.fromEntity).toList(),
    );
  }

  AccidentsSummaryEntity toEntity() {
    return AccidentsSummaryEntity(
      medium: medium,
      serious: serious,
      fatality: fatality,
      details:
          details.map((e) => (e as AccidentsDetailModel).toEntity()).toList(),
    );
  }
}
