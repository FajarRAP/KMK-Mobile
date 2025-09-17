import '../../domain/entities/sustainability_entity.dart';
import 'bucket_model.dart';

class SustainabilityModel extends SustainabilityEntity {
  const SustainabilityModel({
    required super.index,
    required super.buckets,
  });

  SustainabilityEntity toEntity() => SustainabilityEntity(
        index: index,
        buckets: buckets,
      );

  factory SustainabilityModel.fromJson(Map<String, dynamic> json) {
    final buckets = List<Map<String, dynamic>>.from(json['buckets']);

    return SustainabilityModel(
      index: json['sustainabilityIndex'],
      buckets: buckets.map((e) => BucketModel.fromJson(e).toEntity()).toList(),
    );
  }
}
