import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/near_miss_by_org/near_miss_detail_entity.dart';
import '../../domain/entities/near_miss_by_org/near_miss_entity.dart';
import 'near_miss_count_card.dart';

class NearMissOrganizationItemCard extends StatelessWidget {
  const NearMissOrganizationItemCard({
    super.key,
    required this.organizationId,
    required this.nearMiss,
    required this.thresholds,
  });

  final String organizationId;
  final NearMissEntity nearMiss;
  final List<ThresholdEntity> thresholds;

  @override
  Widget build(BuildContext context) {
    // bool _condition(ThresholdEntity e) => e.thresholdName == 'Nearmiss';

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: .7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: context.colors.cardSurface,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              color: nearMiss.opened > 0
                  ? context.colors.yellowKMK
                  : context.colors.greenKMK,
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
                Text(
                  'Critical Near Miss',
                  style: TextStyle(
                    color: context.colors.onSurface,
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
                        hasIcon: true,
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
                        color: context.colors.borderColor,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Expanded(child: SizedBox()),
                      Expanded(
                        child: Text(
                          'Opened',
                          style: TextStyle(
                            color: context.colors.onSurface,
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
                            color: context.colors.onSurface,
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
                        nearMissDetailRoute,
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
                            color: context.colors.borderColor,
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
    final context = navigatorKey.currentContext!;

    return Row(
      children: [
        // Location
        Expanded(
          child: Container(
            alignment: Alignment.centerLeft,
            height: 26,
            child: Text(
              item.location,
              style: TextStyle(color: context.colors.onSurface, fontSize: 12),
            ),
          ),
        ),

        // Opened
        Expanded(
          child: Text(
            '${item.opened}',
            style: TextStyle(
              color: item.opened > 0
                  ? context.colors.yellowKMK
                  : context.colors.onSurface,
              fontSize: 12,
              fontWeight: item.opened > 0 ? FontWeight.w600 : FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // Closed
        Expanded(
          child: Text(
            '${item.closed}',
            style: TextStyle(
              color: item.closed > 0
                  ? context.colors.greenKMK
                  : context.colors.onSurface,
              fontSize: 12,
              fontWeight: item.closed > 0 ? FontWeight.w600 : FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
