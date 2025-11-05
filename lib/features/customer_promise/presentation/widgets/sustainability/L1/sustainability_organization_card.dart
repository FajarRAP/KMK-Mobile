import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/sustainability_entity.dart';
import '../../show_details_button.dart';
import 'sustainability_bucket_card_header.dart';
import 'sustainability_bucket_wrapper.dart';
import 'sustainability_group_card_list.dart';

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
    final hsBucket = widget.sustainability.buckets[0];
    final hrmBucket = widget.sustainability.buckets[1];
    final restBuckets = widget.sustainability.buckets.skip(2).toList();

    final bucketColor = MapColorUtil.instance.mapColor(
        widget.sustainability.index,
        widget.thresholds.getByName('sustainability'));
    final hsColor = MapColorUtil.instance.mapColor(
        hsBucket.rate, widget.thresholds.getByName('health & safety bucket'));
    final hrmColor = MapColorUtil.instance
        .mapColor(hrmBucket.rate, widget.thresholds.getByName('hrm bucket'));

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
          BucketHeader(
            title: widget.organizationId,
            bucketColor: bucketColor,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SustainabilityRate(
                  sustainabilityIndex: widget.sustainability.index,
                  bucketColor: bucketColor,
                ),
                const SizedBox(height: 20),
                // Health & Safety Improvement
                SustainabilityBucketWrapper(
                  children: [
                    SustainabilityBucketCardHeader(
                      bucket: hsBucket,
                      color: hsColor,
                    ),
                    if (_isBucketsAppeared)
                      SustainabilityGroupCardList(
                        organizationId: widget.organizationId,
                        bucket: hsBucket,
                        thresholds: widget.thresholds,
                      ),
                  ],
                ),
                if (_isBucketsAppeared) ...[
                  const SizedBox(height: 30),
                  // HRM Performance
                  SustainabilityBucketWrapper(
                    children: [
                      SustainabilityBucketCardHeader(
                        bucket: hrmBucket,
                        color: hrmColor,
                      ),
                      SustainabilityGroupCardList(
                        organizationId: widget.organizationId,
                        bucket: hrmBucket,
                        thresholds: widget.thresholds,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // Rest Buckets
                  SustainabilityBucketWrapper(
                    children: restBuckets
                        .map((bucket) => SustainabilityGroupCardList(
                            organizationId: widget.organizationId,
                            bucket: bucket,
                            thresholds: widget.thresholds))
                        .toList(),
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
}

class _SustainabilityRate extends StatelessWidget {
  const _SustainabilityRate({
    required this.sustainabilityIndex,
    required this.bucketColor,
  });

  final String sustainabilityIndex;
  final Color bucketColor;

  @override
  Widget build(BuildContext context) {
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
                fontSize: 30,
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
