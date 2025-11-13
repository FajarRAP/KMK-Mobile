import 'package:flutter/material.dart';

import '../../../../../../core/domain/entities/target_entity.dart';
import '../../../../domain/entities/sustainability_detail_entity.dart';
import 'cosma_card_item.dart';

class CosmaContent extends StatelessWidget {
  const CosmaContent({
    super.key,
    required this.sustainabilityDetails,
    required this.targets,
  });

  final List<SustainabilityDetailEntity> sustainabilityDetails;
  final List<TargetEntity> targets;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => CosmaCardItem(
        sustainabilityDetail: sustainabilityDetails[index],
        targets: targets,
      ),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: sustainabilityDetails.length,
      padding: const EdgeInsets.all(10),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
    );
  }
}
