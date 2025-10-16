import 'package:hive_ce/hive.dart';

import '../../domain/entities/sustainability_entity.dart';
import 'bucket_model.dart';

class SustainabilityModel extends SustainabilityEntity with HiveObjectMixin {
  SustainabilityModel({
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

  factory SustainabilityModel.fromEntity(SustainabilityEntity entity) {
    return SustainabilityModel(
      organizationId: entity.organizationId,
      index: entity.index,
      buckets: entity.buckets.map((e) => BucketModel.fromEntity(e)).toList(),
    );
  }

  SustainabilityEntity toEntity() {
    return SustainabilityEntity(
      organizationId: organizationId,
      index: index,
      buckets: buckets,
    );
  }
}
