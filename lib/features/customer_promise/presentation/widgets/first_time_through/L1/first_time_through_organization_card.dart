import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../common/utils/string_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/configs/router/app_router.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/first_time_through_entity.dart';
import 'first_time_through_item_card_widget.dart';
import 'first_time_through_item_widget.dart';

class FirstTimeThroughOrganizationCard extends StatelessWidget {
  const FirstTimeThroughOrganizationCard({
    super.key,
    required this.firstTimeThrough,
    required this.threshold,
    required this.organizationId,
  });

  final FirstTimeThroughEntity firstTimeThrough;
  final ThresholdEntity threshold;
  final String organizationId;

  @override
  Widget build(BuildContext context) {
    final ftt = firstTimeThrough.firstTimeThrough;
    final bottom = firstTimeThrough.bottom;
    final color = MapColorUtil.instance.mapColor(ftt.rate, threshold);

    void onTap(String category, String dataType) {
      final navigation = StringUtil.parseFTTNavigation(
        category: category,
        dataType: dataType,
      );

      context.pushNamed(firstTimeThroughDetailRoute, extra: {
        'organizationId': organizationId,
        'navigation': navigation,
      });
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.borderColor,
          width: .7,
        ),
        borderRadius: BorderRadius.circular(10),
        boxShadow: cardBoxShadow50,
        color: context.colors.cardSurface,
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BucketHeader(
            title: organizationId,
            bucketColor: color,
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                FirstTimeThroughItemWidget(
                  onTap: () => onTap('FTT', 'FTT'),
                  qualityReport: ftt,
                  threshold: threshold,
                  title: 'First Time Through (FTT)',
                ),
                const SizedBox(height: 26),
                ListView.separated(
                  itemBuilder: (context, index) =>
                      FirstTimeThroughItemCardWidget(
                    onTap: () => onTap('FTT', ftt.details[index].name),
                    qualityReportDetail: ftt.details[index],
                    threshold: threshold,
                  ),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemCount: ftt.details.length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                FirstTimeThroughItemWidget(
                  onTap: () => onTap('Bottom', 'FTT'),
                  qualityReport: bottom,
                  threshold: threshold,
                  title: 'Bottom',
                ),
                const SizedBox(height: 26),
                ListView.separated(
                  itemBuilder: (context, index) =>
                      FirstTimeThroughItemCardWidget(
                    onTap: () => onTap('Bottom', bottom.details[index].name),
                    qualityReportDetail: bottom.details[index],
                    threshold: threshold,
                  ),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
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
