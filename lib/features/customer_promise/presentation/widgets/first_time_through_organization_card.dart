import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/string_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_entity.dart';
import 'first_time_through_item_card_widget.dart';
import 'first_time_through_item_widget.dart';

class FirstTimeThroughOrganizationCard extends StatelessWidget {
  const FirstTimeThroughOrganizationCard({
    super.key,
    required this.firstTimeThrough,
    required this.thresholds,
    required this.organizationId,
  });

  final FirstTimeThroughEntity firstTimeThrough;
  final List<ThresholdEntity> thresholds;
  final String organizationId;

  @override
  Widget build(BuildContext context) {
    final ftt = firstTimeThrough.firstTimeThrough;
    final bottom = firstTimeThrough.bottom;
    final color = thresholds.isEmpty
        ? context.colors.greyKMK
        : MapColorUtil.instance.mapColor(
            ftt.rate,
            thresholds
                .firstWhere((e) => e.thresholdName.toLowerCase() == 'ftt'));

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: .7.dg,
        ),
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: cardBoxShadow50,
        color: context.colors.cardSurface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              color: color,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            child: Text(
              organizationId,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
            child: Column(
              children: [
                FirstTimeThroughItemWidget(
                  onTap: () {
                    final navigation = StringUtil.parseFTTNavigation(
                      category: 'FTT',
                      dataType: 'FTT',
                    );

                    context.pushNamed(firstTimeThroughDetailRoute, extra: {
                      'organizationId': organizationId,
                      'navigation': navigation,
                    });
                  },
                  qualityReport: ftt,
                  thresholds: thresholds,
                  title: 'First Time Through (FTT)',
                ),
                SizedBox(height: 26.h),
                ListView.separated(
                  itemBuilder: (context, innerIndex) =>
                      FirstTimeThroughItemCardWidget(
                    onTap: () {
                      final navigation = StringUtil.parseFTTNavigation(
                        category: 'FTT',
                        dataType: ftt.details[innerIndex].name,
                      );

                      context.pushNamed(firstTimeThroughDetailRoute, extra: {
                        'organizationId': organizationId,
                        'navigation': navigation,
                      });
                    },
                    qualityReportDetail: ftt.details[innerIndex],
                    thresholds: thresholds,
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemCount: ftt.details.length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
            child: Column(
              children: [
                FirstTimeThroughItemWidget(
                  onTap: () {
                    final navigation = StringUtil.parseFTTNavigation(
                      category: 'Bottom',
                      dataType: 'FTT',
                    );

                    context.pushNamed(firstTimeThroughDetailRoute, extra: {
                      'organizationId': organizationId,
                      'navigation': navigation,
                    });
                  },
                  qualityReport: bottom,
                  thresholds: thresholds,
                  title: 'Bottom',
                ),
                SizedBox(height: 26.h),
                ListView.separated(
                  itemBuilder: (context, innerIndex) =>
                      FirstTimeThroughItemCardWidget(
                    onTap: () {
                      final navigation = StringUtil.parseFTTNavigation(
                        category: 'Bottom',
                        dataType: bottom.details[innerIndex].name,
                      );

                      context.pushNamed(firstTimeThroughDetailRoute, extra: {
                        'organizationId': organizationId,
                        'navigation': navigation,
                      });
                    },
                    qualityReportDetail: bottom.details[innerIndex],
                    thresholds: thresholds,
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemCount: bottom.details.length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
