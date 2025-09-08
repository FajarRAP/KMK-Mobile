import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/by_organization/sustainability_by_organization_entity.dart';
import 'bucket_model.dart';

part 'sustainability_by_organization_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SustainabilityByOrganizationModel {
  final String sustainabilityIndex;
  final List<BucketModel> buckets;

  SustainabilityByOrganizationModel({
    required this.sustainabilityIndex,
    required this.buckets,
  });

  factory SustainabilityByOrganizationModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SustainabilityByOrganizationModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SustainabilityByOrganizationModelToJson(this);

  SustainabilityByOrganizationEntity toEntity() {
    return SustainabilityByOrganizationEntity(
      sustainabilityIndex: sustainabilityIndex,
      buckets: buckets.map((e) => e.toEntity()).toList(),
    );
  }
}
