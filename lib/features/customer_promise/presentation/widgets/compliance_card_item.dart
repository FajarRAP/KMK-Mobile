import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/sustainability_detail_entity.dart';

class ComplianceCardItem extends StatelessWidget {
  const ComplianceCardItem({
    super.key,
    required this.sustainabilityDetail,
  });

  final SustainabilityDetailEntity sustainabilityDetail;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(5),
        color: AppColors.greyF2F5F6,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                sustainabilityDetail.categoryName,
                style: const TextStyle(
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                sustainabilityDetail.total,
                style: const TextStyle(
                  color: AppColors.blackKMK,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.greenKMK,
              borderRadius: BorderRadius.circular(5),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            child: Text(
              sustainabilityDetail.format,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
