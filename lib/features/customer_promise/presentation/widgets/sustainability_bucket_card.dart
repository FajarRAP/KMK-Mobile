import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/bucket_entity.dart';
import 'sustainability_group_card.dart';

class SustainabilityBucketCard extends StatelessWidget {
  const SustainabilityBucketCard({
    super.key,
    required this.organizationId,
    required this.bucket,
    required this.isBucketsAppeared,
    this.showBucketName = true,
  });

  final String organizationId;
  final BucketEntity bucket;
  final bool isBucketsAppeared;
  final bool showBucketName;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: showBucketName
          ? BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor),
              borderRadius: BorderRadius.circular(10.r),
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
                  color: AppColors.blackKMK,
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
                        color: AppColors.yellowKMK,
                        // switch (bucket.color) {
                        //   'red' => AppColors.redKMK,
                        //   'yellow' => AppColors.yellowKMK,
                        //   'green' => AppColors.greenKMK,
                        //   _ => AppColors.greyKMK,
                        // },
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0.0,
                        end: bucket.rate.removePercentToDouble / 100,
                      ),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          backgroundColor: AppColors.linearProgressBgColor,
                          minHeight: 14.h,
                          borderRadius: BorderRadius.circular(20),
                          value: value,
                          valueColor: const AlwaysStoppedAnimation(
                            AppColors.yellowKMK,
                            // switch (bucket.color) {
                            //   'red' => AppColors.redKMK,
                            //   'yellow' => AppColors.yellowKMK,
                            //   'green' => AppColors.greenKMK,
                            //   _ => AppColors.greyKMK,
                            // },
                          ),
                        );
                      },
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
                onTap: () => context.pushNamed(
                  'sustainability-detail',
                  extra: {
                    'organizationId': organizationId,
                    'bucketName': bucket.name,
                    'groupName': bucket.groups[index].name,
                  },
                ),
                group: bucket.groups[index],
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemCount: bucket.groups.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
