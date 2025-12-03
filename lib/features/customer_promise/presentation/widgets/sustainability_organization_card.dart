import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/sustainability_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import 'show_details_button.dart';
import 'sustainability_bucket_card.dart';

class SustainabilityOrganizationCard extends StatefulWidget {
  const SustainabilityOrganizationCard({
    super.key,
    required this.organizationId,
    required this.sustainability,
    required this.thresholds,
  });

  final String organizationId;
  final SustainabilityEntity sustainability;
  final List<ThresholdEntity> thresholds;

  @override
  State<SustainabilityOrganizationCard> createState() =>
      _SustainabilityOrganizationCardState();
}

class _SustainabilityOrganizationCardState
    extends State<SustainabilityOrganizationCard> {
  var _isBucketsAppeared = false;

  @override
  Widget build(BuildContext context) {
    final bucketColor = widget.thresholds.isNotEmpty
        ? MapColorUtil.instance.mapColor(
            widget.sustainability.index,
            widget.thresholds.firstWhere(_condition),
          )
        : context.colors.greyKMK;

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
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
            buildWhen: (previous, current) => current is FetchSustainability,
            builder: (context, state) {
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
                  thresholds: widget.thresholds,
                  isBucketsAppeared: _isBucketsAppeared,
                ),
                if (_isBucketsAppeared) ...[
                  SizedBox(height: 30.h),
                  // HRM Performance
                  SustainabilityBucketCard(
                    organizationId: widget.organizationId,
                    bucket: widget.sustainability.buckets[1],
                    thresholds: widget.thresholds,
                    isBucketsAppeared: _isBucketsAppeared,
                  ),
                  SizedBox(height: 30.h),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: context.colors.borderColor),
                      borderRadius: BorderRadius.circular(10),
                      color: context.colors.cardSurfaceSoft,
                    ),
                    child: ListView.separated(
                      itemBuilder: (context, index) => SustainabilityBucketCard(
                        organizationId: widget.organizationId,
                        bucket: widget.sustainability.buckets[index + 2],
                        thresholds: widget.thresholds,
                        isBucketsAppeared: _isBucketsAppeared,
                        showBucketName: false,
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemCount: widget.sustainability.buckets.length - 2,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                ShowDetailsButton(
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
    final bucketColor = widget.thresholds.isNotEmpty
        ? MapColorUtil.instance.mapColor(
            sustainabilityIndex, widget.thresholds.firstWhere(_condition))
        : context.colors.greyKMK;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 17,
      children: [
        Text(
          'Sustainability Rate',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: context.colors.onSurface,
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
  }
}

bool _condition(ThresholdEntity e) =>
    e.thresholdName.toLowerCase() == 'sustainability';
