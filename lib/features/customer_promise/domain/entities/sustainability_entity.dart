import 'package:equatable/equatable.dart';

import 'bucket_entity.dart';

class SustainabilityEntity extends Equatable {
  const SustainabilityEntity({
    required this.organizationId,
    required this.index,
    required this.buckets,
  });

  final String organizationId;
  final String index;
  final List<BucketEntity> buckets;

  @override
  List<Object?> get props => [index, buckets];
}
