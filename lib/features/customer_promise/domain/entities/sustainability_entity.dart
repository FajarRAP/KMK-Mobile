import 'package:equatable/equatable.dart';

import 'bucket_entity.dart';
import 'group_entity.dart';

class SustainabilityEntity extends Equatable {
  const SustainabilityEntity({
    required this.organizationId,
    required this.index,
    required this.buckets,
  });

  factory SustainabilityEntity.empty(String organizationId) =>
      SustainabilityEntity(
        organizationId: organizationId,
        index: 'N/A',
        buckets: [
          BucketEntity.empty('Health & Safety Improvement', [
            GroupEntity.empty('Injury Illness Rate', ['0', '0', '0', '0', '0']),
            GroupEntity.empty('LTIR', ['0', '0', '0', '0']),
            GroupEntity.empty('Safe Machine Rate', ['0', '0', '0']),
            GroupEntity.empty('Safety Facilitator Rate', ['0', '0']),
            GroupEntity.empty('COSMA', []),
          ]),
          BucketEntity.empty('HRM Performance', [
            GroupEntity.empty('Absenteeism Rate', []),
            GroupEntity.empty('Turnover Rate', []),
            GroupEntity.empty('Gender Equity Index', []),
          ]),
          BucketEntity.empty('Energy Usage / Pr', [
            GroupEntity.empty('Energy Usage / Pr', []),
          ]),
          BucketEntity.empty('Carbon Emission / Pr', [
            GroupEntity.empty('Carbon Emission / Pr', []),
          ]),
          BucketEntity.empty('Compliance', [
            GroupEntity.empty('Compliance', []),
          ]),
          BucketEntity.empty('Waste / Pr', [
            GroupEntity.empty('Waste / Pr', []),
          ]),
          BucketEntity.empty('Energy Recovery / Pr', [
            GroupEntity.empty('Energy Recovery / Pr', []),
          ]),
        ],
      );

  final String organizationId;
  final String index;
  final List<BucketEntity> buckets;

  @override
  List<Object?> get props => [index, buckets];
}
