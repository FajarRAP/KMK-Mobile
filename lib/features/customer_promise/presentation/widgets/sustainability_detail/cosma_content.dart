import 'package:flutter/material.dart';

import '../../../domain/entities/sustainability_detail_entity.dart';
import '../cosma_card_item.dart';

class CosmaContent extends StatelessWidget {
  const CosmaContent({
    super.key,
    required this.sustainabilityDetails,
  });

  final List<SustainabilityDetailEntity> sustainabilityDetails;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => CosmaCardItem(
        sustainabilityDetail: sustainabilityDetails[index],
      ),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: sustainabilityDetails.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
    );
  }
}
