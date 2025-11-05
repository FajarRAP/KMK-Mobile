import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../domain/entities/bucket_entity.dart';
import '../../../../domain/entities/group_entity.dart';
import 'sustainability_group_card.dart';

class SustainabilityGroupCardList extends StatelessWidget {
  const SustainabilityGroupCardList({
    super.key,
    required this.organizationId,
    required this.bucket,
    required this.thresholds,
  });

  final String organizationId;
  final BucketEntity bucket;
  final List<ThresholdEntity> thresholds;

  @override
  Widget build(BuildContext context) {
    void onTap(GroupEntity group) => switch (group.name) {
          'Injury Illness Rate' => null,
          'LTIR' => null,
          'Safe Machine Rate' => null,
          'Safety Facilitator Rate' => null,
          _ => () => context.pushNamed(
                sustainabilityDetailRoute,
                extra: {
                  'organizationId': organizationId,
                  'bucketName': bucket.name,
                  'groupName': group.name,
                },
              )
        };

    return Column(
      spacing: 10,
      children: bucket.groups
          .map((group) => SustainabilityGroupCard(
                onTap: () => onTap(group),
                group: group,
                thresholds: thresholds,
              ))
          .toList(),
    );
  }
}
