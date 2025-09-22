import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_detail_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import 'near_miss_count_card.dart';

class NearMissOrganizationItemCard extends StatelessWidget {
  const NearMissOrganizationItemCard({
    super.key,
    required this.organizationId,
    required this.nearMiss,
    required this.threshold,
  });

  final String organizationId;
  final NearMissEntity nearMiss;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderColor,
          width: 0.7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(10.r),
              ),
              color:
                  nearMiss.opened > 0 ? AppColors.redKMK : AppColors.greenKMK,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 4.h,
            ),
            width: double.infinity,
            child: Text(
              organizationId,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Critical Near Miss',
                  style: TextStyle(
                    color: AppColors.blackKMK,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: NearMissCountCard(
                        text: 'Opened',
                        value: nearMiss.opened,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: NearMissCountCard(
                        text: 'Closed',
                        value: nearMiss.closed,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 0.5.w,
                        color: AppColors.borderColor,
                      ),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Expanded(child: SizedBox()),
                      Expanded(
                        child: Text(
                          'Opened',
                          style: TextStyle(
                            color: AppColors.blackKMK,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Closed',
                          style: TextStyle(
                            color: AppColors.blackKMK,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                ...List.generate(
                  nearMiss.details.length,
                  (index) => GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        'near-miss-detail',
                        queryParameters: {
                          'organizationId': organizationId,
                          'location': nearMiss.details[index].location,
                        },
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            width: 0.5.w,
                            color: AppColors.borderColor,
                          ),
                        ),
                      ),
                      child: _buildTableRow(nearMiss.details[index]),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Row _buildTableRow(NearMissDetailEntity item) {
    return Row(
      children: [
        Expanded(
          child: Container(
            alignment: Alignment.centerLeft,
            height: 26,
            child: Text(
              item.location,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
        Expanded(
          child: Text(
            '${item.opened}',
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: Text(
            '${item.closed}',
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
