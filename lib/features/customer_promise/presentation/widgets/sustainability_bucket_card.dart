import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/bucket_entity.dart';
import 'sustainability_group_card.dart';

class SustainabilityBucketCard extends StatelessWidget {
  const SustainabilityBucketCard({
    super.key,
    required this.organizationId,
    required this.bucket,
    required this.thresholds,
    required this.isBucketsAppeared,
    this.showBucketName = true,
  });

  final String organizationId;
  final BucketEntity bucket;
  final List<ThresholdEntity> thresholds;
  final bool isBucketsAppeared;
  final bool showBucketName;

  @override
  Widget build(BuildContext context) {
    print(isBucketsAppeared);

    final bucketColor = thresholds.isNotEmpty
        ? switch (bucket.name) {
            'Health & Safety Improvement' => MapColorUtil.instance.mapColor(
                bucket.rate,
                thresholds.firstWhere((e) =>
                    e.thresholdName.toLowerCase() == 'health & safety bucket')),
            'HRM PERFORMANCE' => MapColorUtil.instance.mapColor(
                bucket.rate,
                thresholds.firstWhere(
                    (e) => e.thresholdName.toLowerCase() == 'hrm bucket')),
            _ => context.colors.greyKMK,
          }
        : context.colors.greyKMK;

    return Container(
      decoration: showBucketName
          ? BoxDecoration(
              color: context.colors.cardSurfaceSoft,
              border: Border.all(color: context.colors.borderColor),
              borderRadius: BorderRadius.circular(10),
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showBucketName) ...[
            Padding(
              padding: EdgeInsets.only(left: 10.w, top: 10.h),
              child: Text(
                bucket.name,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: context.colors.onSurface,
                ),
              ),
            ),
            SizedBox(height: 17.h),
            Padding(
              padding: EdgeInsets.only(left: 20.w, right: 10.w),
              child: Row(
                spacing: 10.w,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      bucket.rate == '...' ? '0%' : bucket.rate,
                      style: TextStyle(
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w600,
                        color: bucketColor,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: AnimatedLinearProgressIndicator(
                      color: bucketColor,
                      result: '${bucket.rate.removePercentToDouble}',
                      target: '100',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
          ],
          if (isBucketsAppeared) ...[
            ListView.separated(
              itemBuilder: (context, index) => SustainabilityGroupCard(
                onTap: switch (bucket.groups[index].name) {
                  'Injury Illness Rate' => null,
                  'LTIR' => null,
                  'Safe Machine Rate' => null,
                  'Safety Facilitator Rate' => null,
                  _ => () => context.pushNamed(
                        sustainabilityDetailRoute,
                        extra: {
                          'organizationId': organizationId,
                          'bucketName': bucket.name,
                          'groupName': bucket.groups[index].name,
                        },
                      )
                },
                group: bucket.groups[index],
                thresholds: thresholds,
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemCount: bucket.groups.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
            ),
          ],
        ],
      ),
    );
  }
}
