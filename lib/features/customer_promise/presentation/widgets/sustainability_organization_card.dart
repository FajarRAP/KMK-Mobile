import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../../sustainability/presentation/widgets/view_details_button_widget.dart';
import '../bloc/customer_promise_bloc.dart';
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
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow,
        color: Colors.white,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
            buildWhen: (previous, current) => current is FetchSustainability,
            builder: (context, state) {
              final bucketColor = switch (state) {
                final FetchSustainabilityLoaded s => MapColorUtil.mapColor(
                    widget.sustainability.index,
                    s.thresholds.firstWhere(_condition)),
                _ => AppColors.greyKMK,
              };

              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  color: bucketColor,
                ),
                child: Text(
                  widget.organizationId,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSustainabilityRate(),
                SizedBox(height: 20.h),
                // Health & Safety Improvement
                SustainabilityBucketCard(
                  organizationId: widget.organizationId,
                  bucket: widget.sustainability.buckets[0],
                  isBucketsAppeared: _isBucketsAppeared,
                ),
                if (_isBucketsAppeared) ...[
                  SizedBox(height: 30.h),
                  // HRM Performance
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

  Widget _buildSustainabilityRate() {
    final sustainabilityIndex = widget.sustainability.index;
    return BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
      buildWhen: (previous, current) => current is FetchSustainability,
      builder: (context, state) {
        final bucketColor = switch (state) {
          final FetchSustainabilityLoaded s => MapColorUtil.mapColor(
              widget.sustainability.index, s.thresholds.firstWhere(_condition)),
          _ => AppColors.greyKMK,
        };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 17,
          children: [
            const Text(
              'Sustainability Rate',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.blackKMK,
              ),
            ),
            Row(
              spacing: 17,
              children: [
                Text(
                  sustainabilityIndex,
                  style: TextStyle(
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w600,
                    color: bucketColor,
                  ),
                ),
                Expanded(
                  child: AnimatedLinearProgressIndicator(
                    color: bucketColor,
                    result: '${sustainabilityIndex.removePercentToDouble}',
                    target: '100',
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

bool _condition(ThresholdEntity e) =>
    e.category.toLowerCase() == 'sustainability' &&
    e.thresholdName.toLowerCase() == 'sustainability';
