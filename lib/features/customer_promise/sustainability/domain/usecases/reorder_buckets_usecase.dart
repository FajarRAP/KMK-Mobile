import 'package:kmk/features/customer_promise/sustainability/domain/entities/by_organization/bucket_entity.dart';

class ReorderBucketsUseCase {
  /// The order of the bucket is (based on their web):
  /// 1. Health & Safety Improvement
  /// 2. HRM Performance
  /// 3. Energy Usage / Pr
  /// 4. Carbon Emission / Pr
  /// 5. Compliance
  /// 6. Waste / Pr
  /// 7. Energy Recovery
  List<BucketEntity> call(List<BucketEntity> buckets) {
    final healthSafety = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'Health & Safety Improvement',
    );
    final hrmPerformance = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'HRM PERFORMANCE',
    );
    final energyUsage = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'Energy Usage / Pr',
    );
    final carbonEmission = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'Carbon Emission / Pr',
    );
    final compliance = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'Compliance',
    );
    final waste = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'Waste / Pr',
    );
    final energyRecovery = buckets.firstWhere(
      (bucket) => bucket.bucketName == 'Energy Recovery',
    );

    final reorderBuckets = [
      healthSafety,
      hrmPerformance,
      energyUsage,
      carbonEmission,
      compliance,
      waste,
      energyRecovery,
    ];

    return reorderBuckets;
  }
}
