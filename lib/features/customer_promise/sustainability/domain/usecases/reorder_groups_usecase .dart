import 'package:kmk/features/customer_promise/sustainability/domain/entities/by_organization/bucket_entity.dart';
import 'package:kmk/features/customer_promise/sustainability/domain/entities/by_organization/group_entity.dart';

class ReorderGroupsUseCase {
  List<GroupEntity> call(BucketEntity bucket, List<GroupEntity> groups) {
    if (bucket.bucketName == 'Health & Safety Improvement') {
      final injuryIllnessRate = groups.firstWhere(
        (group) => group.groupName == 'Injury Illness Rate',
      );
      final ltir = groups.firstWhere((group) => group.groupName == 'LTIR');
      final safeMachineRate = groups.firstWhere(
        (group) => group.groupName == 'Safe Machine Rate',
      );
      final safetyFacilitatorRate = groups.firstWhere(
        (group) => group.groupName == 'Safety Facilitator Rate',
      );
      final cosma = groups.firstWhere((group) => group.groupName == 'COSMA');

      final reorderGroups = [
        injuryIllnessRate,
        ltir,
        safeMachineRate,
        safetyFacilitatorRate,
        cosma,
      ];

      return reorderGroups;
    } else if (bucket.bucketName == 'HRM PERFORMANCE') {
      final absenteeismRate = groups.firstWhere(
        (group) => group.groupName == 'Absenteeism Rate',
      );
      final turnoverRate = groups.firstWhere(
        (group) => group.groupName == 'Turnover Rate',
      );
      final genderEquityIndex = groups.firstWhere(
        (group) => group.groupName == 'Gender Equity index',
      );

      final reorderGroups = [absenteeismRate, turnoverRate, genderEquityIndex];

      return reorderGroups;
    }

    return groups;
  }
}
