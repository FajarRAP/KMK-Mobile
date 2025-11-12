import 'package:flutter/material.dart';

import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/configs/theme/app_colors.dart';
import '../../../../domain/entities/sustainability_detail_entity.dart';
import '../../compliance_card_item.dart';

class ComplianceContent extends StatelessWidget {
  const ComplianceContent({
    super.key,
    required this.sustainabilityDetails,
  });

  final List<SustainabilityDetailEntity> sustainabilityDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(10),
      child: ListView.separated(
        itemBuilder: (context, index) {
          final firstIndex = index * 2;
          final secondIndex = firstIndex + 1;
          final isOdd = secondIndex >= sustainabilityDetails.length;

          return Row(
            children: [
              Expanded(
                child: ComplianceCardItem(
                  sustainabilityDetail: sustainabilityDetails[firstIndex],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: isOdd
                    ? const SizedBox()
                    : ComplianceCardItem(
                        sustainabilityDetail:
                            sustainabilityDetails[secondIndex],
                      ),
              ),
            ],
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 15),
        itemCount: (sustainabilityDetails.length / 2).ceil(),
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
      ),
    );
  }
}
