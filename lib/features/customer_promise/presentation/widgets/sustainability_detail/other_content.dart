import 'package:flutter/material.dart';

import '../../../../../core/configs/constants/constants.dart';
import '../../../domain/entities/sustainability_detail_entity.dart';
import '../sustainability_detail_table.dart';
import '../sustainability_detail_table_alternative.dart';

class OtherContent extends StatelessWidget {
  const OtherContent({
    super.key,
    required this.groupName,
    required this.sustainabilityDetails,
  });

  final String groupName;
  final List<SustainabilityDetailEntity> sustainabilityDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: switch (groupName) {
        'Energy Usage / Pr' ||
        'Carbon Emission / Pr' ||
        'Waste / Pr' =>
          SustainabilityDetailTableAlternative(
            groupName: groupName,
            sustainabilityDetails: sustainabilityDetails,
          ),
        _ => SustainabilityDetailTable(
            sustainabilityDetails: sustainabilityDetails,
          ),
      },
    );
  }
}
