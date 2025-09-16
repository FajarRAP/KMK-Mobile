import 'package:flutter/material.dart';

import '../../../../core/configs/theme/app_colors.dart';

class ComplianceCardItem extends StatelessWidget {
  const ComplianceCardItem({
    super.key,
    required this.achivement,
    required this.name,
    required this.status,
  });

  final String achivement;
  final String name;
  final String status;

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
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                achivement,
                style: const TextStyle(
                  color: AppColors.blackKMK,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.greenKMK,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            child: Text(status),
          ),
        ],
      ),
    );
  }
}
