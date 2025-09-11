import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/features/customer_promise/sustainability/presentation/widgets/view_details_button_widget.dart';

import '../../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/by_organization/sustainability_by_organization_entity.dart';
import 'bucket_card_widget.dart';

class OrganizationCardWidget extends StatefulWidget {
  final String orgId;
  final SustainabilityByOrganizationEntity data;

  const OrganizationCardWidget(
      {super.key, required this.orgId, required this.data});

  @override
  State<OrganizationCardWidget> createState() => _OrganizationCardWidgetState();
}

class _OrganizationCardWidgetState extends State<OrganizationCardWidget> {
  bool isBucketsAppeared = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            blurRadius: 25.r,
            color: Colors.black.withValues(alpha: 0.2),
          ),
          BoxShadow(
            blurRadius: 10.r,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Org id
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 4.h),
            decoration: BoxDecoration(
              color: switch (widget.data.color) {
                'red' => AppColors.redKMK,
                'yellow' => AppColors.yellowKMK,
                'green' => AppColors.greenKMK,
                _ => AppColors.greyKMK,
              },
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
              ),
            ),
            child: Text(
              widget.orgId,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10.dg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSustainabilityRate(),
                SizedBox(height: 20.h),
                BucketCardWidget(
                  bucket: widget.data.buckets[0],
                  isBucketsAppeared: isBucketsAppeared,
                ),
                if (isBucketsAppeared) ...[
                  SizedBox(height: 30.h),
                  BucketCardWidget(
                    bucket: widget.data.buckets[1],
                    isBucketsAppeared: isBucketsAppeared,
                  ),
                  SizedBox(height: 30.h),
                  Container(
                    padding: EdgeInsets.only(top: 10.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.borderColor),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Column(
                      children: [
                        BucketCardWidget(
                          bucket: widget.data.buckets[2],
                          isBucketsAppeared: isBucketsAppeared,
                          showBucketName: false,
                        ),
                        BucketCardWidget(
                          bucket: widget.data.buckets[3],
                          isBucketsAppeared: isBucketsAppeared,
                          showBucketName: false,
                        ),
                        BucketCardWidget(
                          bucket: widget.data.buckets[4],
                          isBucketsAppeared: isBucketsAppeared,
                          showBucketName: false,
                        ),
                        BucketCardWidget(
                          bucket: widget.data.buckets[5],
                          isBucketsAppeared: isBucketsAppeared,
                          showBucketName: false,
                        ),
                        BucketCardWidget(
                          bucket: widget.data.buckets[6],
                          isBucketsAppeared: isBucketsAppeared,
                          showBucketName: false,
                        ),
                      ],
                    ),
                  ),
                ],
                SizedBox(height: 10.h),
                ViewDetailsButtonWidget(
                  isButtonPressed: isBucketsAppeared,
                  onPressed: () {
                    setState(() {
                      isBucketsAppeared = !isBucketsAppeared;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Column _buildSustainabilityRate() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 17.h,
      children: [
        Text(
          'Sustainability Rate',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackKMK,
          ),
        ),
        Row(
          spacing: 17.w,
          children: [
            Text(
              widget.data.sustainabilityIndex,
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w600,
                color: switch (widget.data.color) {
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
                  end: double.parse(
                        widget.data.sustainabilityIndex.replaceAll('%', ''),
                      ) /
                      100,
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
                      switch (widget.data.color) {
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
      ],
    );
  }
}
