// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'bucket_entity.dart';

class SustainabilityByOrganizationEntity {
  final String sustainabilityIndex;
  final List<BucketEntity> buckets;
  final String? color;

  SustainabilityByOrganizationEntity({
    required this.sustainabilityIndex,
    required this.buckets,
    this.color,
  });

  SustainabilityByOrganizationEntity copyWith({
    String? sustainabilityIndex,
    List<BucketEntity>? buckets,
    String? color,
  }) {
    return SustainabilityByOrganizationEntity(
      sustainabilityIndex: sustainabilityIndex ?? this.sustainabilityIndex,
      buckets: buckets ?? this.buckets,
      color: color ?? this.color,
    );
  }
}
