import 'package:flutter/material.dart';

import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../domain/entities/sustainability_detail_entity.dart';

class ComplianceCardItem extends StatelessWidget {
  const ComplianceCardItem({
    super.key,
    required this.sustainabilityDetail,
  });

  final SustainabilityDetailEntity sustainabilityDetail;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(5),
        boxShadow: BoxShadows.cardBoxShadow50,
        color: context.colors.greyF2F5F6,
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
                style: TextStyle(
                  color: context.colors.resultTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                sustainabilityDetail.total,
                style: TextStyle(
                  color: context.colors.resultTextColor,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.colors.greenKMK,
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
