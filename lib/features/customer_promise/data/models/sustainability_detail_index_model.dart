import '../../domain/entities/sustainability_detail_index_entity.dart';

class SustainabilityDetailIndexModel extends SustainabilityDetailIndexEntity {
  const SustainabilityDetailIndexModel({
    required super.indexName,
    required super.target,
    required super.result,
    required super.achievement,
  });

  factory SustainabilityDetailIndexModel.fromJson(Map<String, dynamic> json) {
    return SustainabilityDetailIndexModel(
      indexName: json['indexName'],
      target: json['target'],
      result: json['result'],
      achievement: json['achievement'],
    );
  }

  SustainabilityDetailIndexEntity toEntity() {
    return SustainabilityDetailIndexEntity(
      indexName: indexName,
      target: target,
      result: result,
      achievement: achievement,
    );
  }
}
