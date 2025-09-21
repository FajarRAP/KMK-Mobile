import '../../domain/entities/sustainability_entity.dart';
import 'bucket_model.dart';

class SustainabilityModel extends SustainabilityEntity {
  const SustainabilityModel({
    required super.organizationId,
    required super.index,
    required super.buckets,
  });

  factory SustainabilityModel.fromJson(
      String organizationId, Map<String, dynamic> json) {
    final buckets = List<Map<String, dynamic>>.from(json['buckets']);

    return SustainabilityModel(
      organizationId: organizationId,
      index: json['sustainabilityIndex'],
      buckets: buckets.map((e) => BucketModel.fromJson(e).toEntity()).toList(),
    );
  }

  SustainabilityEntity toEntity() => SustainabilityEntity(
        organizationId: organizationId,
        index: index,
        buckets: buckets,
      );
}
