import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/by_organization/bucket_entity.dart';
import 'group_card_widget.dart';

class BucketCardWidget extends StatelessWidget {
  final BucketEntity bucket;
  final bool isBucketsAppeared;
  final bool showBucketName;

  const BucketCardWidget({
    super.key,
    required this.bucket,
    required this.isBucketsAppeared,
    this.showBucketName = true,
  });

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
                bucket.bucketName == 'HRM PERFORMANCE'
                    ? 'HRM Performance'
                    : bucket.bucketName,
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
                  Text(
                    bucket.rate,
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w600,
                      color: switch (bucket.color) {
                        'red' => AppColors.redKMK,
                        'yellow' => AppColors.yellowKMK,
                        'green' => AppColors.greenKMK,
                        _ => AppColors.greyKMK,
                      },
                    ),
                  ),
                  Expanded(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0.0,
                        end:
                            double.parse(bucket.rate.replaceAll('%', '')) / 100,
                      ),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return LinearProgressIndicator(
                          backgroundColor: AppColors.linearProgressBgColor,
                          minHeight: 14.h,
                          borderRadius: BorderRadius.circular(20),
                          value: value,
                          valueColor: AlwaysStoppedAnimation(
                            switch (bucket.color) {
                              'red' => AppColors.redKMK,
                              'yellow' => AppColors.yellowKMK,
                              'green' => AppColors.greenKMK,
                              _ => AppColors.greyKMK,
                            },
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
          if (isBucketsAppeared)
            ...List.generate(bucket.groups.length, (index) {
              final group = bucket.groups[index];
              return GroupCardWidget(group: group);
            }),
        ],
      ),
    );
  }
}
