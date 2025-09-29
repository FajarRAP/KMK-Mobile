import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../sustainability/presentation/widgets/view_details_button_widget.dart';
import 'sustainability_bucket_card.dart';

class SustainabilityOrganizationCard extends StatefulWidget {
  const SustainabilityOrganizationCard({
    super.key,
    required this.organizationId,
    required this.sustainability,
  });

  final String organizationId;
  final SustainabilityEntity sustainability;

  @override
  State<SustainabilityOrganizationCard> createState() =>
      _SustainabilityOrganizationCardState();
}

class _SustainabilityOrganizationCardState
    extends State<SustainabilityOrganizationCard> {
  var _isBucketsAppeared = false;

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
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.r, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.yellowKMK,
              // color: switch (widget.data.color) {
              //   'red' => AppColors.redKMK,
              //   'yellow' => AppColors.yellowKMK,
              //   'green' => AppColors.greenKMK,
              //   _ => AppColors.greyKMK,
              // },
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(10.r),
              ),
            ),
            child: Text(
              widget.organizationId,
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
                SustainabilityBucketCard(
                  organizationId: widget.organizationId,
                  bucket: widget.sustainability.buckets[0],
                  isBucketsAppeared: _isBucketsAppeared,
                ),
                if (_isBucketsAppeared) ...[
                  SizedBox(height: 30.h),
                  SustainabilityBucketCard(
                    organizationId: widget.organizationId,
                    bucket: widget.sustainability.buckets[1],
                    isBucketsAppeared: _isBucketsAppeared,
                  ),
                  SizedBox(height: 30.h),
                  Container(
                    padding: EdgeInsets.only(top: 10.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.borderColor),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: ListView.builder(
                      itemBuilder: (context, index) => SustainabilityBucketCard(
                        organizationId: widget.organizationId,
                        bucket: widget.sustainability.buckets[index + 2],
                        isBucketsAppeared: _isBucketsAppeared,
                        showBucketName: false,
                      ),
                      itemCount: widget.sustainability.buckets.length - 2,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                    ),
                  ),
                ],
                SizedBox(height: 10.h),
                ViewDetailsButtonWidget(
                  onPressed: () =>
                      setState(() => _isBucketsAppeared = !_isBucketsAppeared),
                  isButtonPressed: _isBucketsAppeared,
                )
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
              widget.sustainability.index,
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.yellowKMK,
                // color: switch (widget.data.color) {
                //   'red' => AppColors.redKMK,
                //   'yellow' => AppColors.yellowKMK,
                //   'green' => AppColors.greenKMK,
                //   _ => AppColors.greyKMK,
                // },
              ),
            ),
            Expanded(
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: 0.0,
                  end: widget.sustainability.index.removePercentToDouble / 100,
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
                      // switch (widget.data.color) {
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
      ],
    );
  }
}
