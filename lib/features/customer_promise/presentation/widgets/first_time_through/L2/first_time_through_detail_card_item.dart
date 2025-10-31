import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/configs/constants/constants.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/first_time_through_category_entity.dart';
import '../../../../domain/entities/quality_report_detail_entity.dart';
import 'first_time_through_detail_item.dart';

class FirstTimeThroughDetailCardItemWidget extends StatefulWidget {
  const FirstTimeThroughDetailCardItemWidget({
    super.key,
    required this.firstTimeThroughCategory,
    required this.thresholds,
  });

  final FirstTimeThroughCategoryEntity firstTimeThroughCategory;
  final List<ThresholdEntity> thresholds;

  @override
  State<FirstTimeThroughDetailCardItemWidget> createState() =>
      _FirstTimeThroughDetailCardItemWidgetState();
}

class _FirstTimeThroughDetailCardItemWidgetState
    extends State<FirstTimeThroughDetailCardItemWidget> {
  var _isTableAppeared = false;

  @override
  Widget build(BuildContext context) {
    final report = widget.firstTimeThroughCategory.report;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BucketHeader(
            title: report.name,
            bucketColor: MapColorUtil.instance
                .mapColor(report.rate, widget.thresholds[0]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FirstTimeThroughDetailItem(
                  title: 'FTT',
                  rate: report.rate,
                  result: report.result,
                  plan: report.plan,
                  rateColor: MapColorUtil.instance.mapColor(
                    report.rate,
                    widget.thresholds[1],
                  ),
                ),
                if (_isTableAppeared)
                  _Table(
                    rows: widget.firstTimeThroughCategory.details,
                    fttDetailRateColor: (rate) => MapColorUtil.instance
                        .mapColor(rate, widget.thresholds[2]),
                  ),
                SizedBox(
                  height: 32,
                  child: OutlinedButton(
                    onPressed: () =>
                        setState(() => _isTableAppeared = !_isTableAppeared),
                    style: OutlinedButton.styleFrom(
                      overlayColor: context.colors.borderColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                      side: BorderSide(
                        color: context.colors.primaryIdeasBlue,
                        width: .7,
                      ),
                    ),
                    child: Text(
                      _isTableAppeared ? 'Hide' : 'View Details',
                      style: TextStyle(
                        color: context.colors.primaryIdeasBlue,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Table extends StatelessWidget {
  const _Table({
    required this.rows,
    required this.fttDetailRateColor,
  });

  final List<QualityReportDetailEntity> rows;
  final Color Function(String rate) fttDetailRateColor;

  @override
  Widget build(BuildContext context) {
    final headerStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: context.colors.onSurface,
    );
    final rowStyle = TextStyle(
      fontSize: 12,
      color: context.colors.onSurface,
      fontWeight: FontWeight.w400,
    );

    return Table(
      border: TableBorder(
        bottom: BorderSide(
          color: context.colors.borderColor,
          width: .7,
        ),
        horizontalInside: BorderSide(
          color: context.colors.borderColor,
          width: .7,
        ),
      ),
      columnWidths: const {
        0: FlexColumnWidth(4.5),
        1: FlexColumnWidth(3),
        2: FlexColumnWidth(3),
        3: FlexColumnWidth(5),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Text('Line', style: headerStyle),
            ),
            Text('FTT', style: headerStyle),
            Text('A-Grade', style: headerStyle),
            Text('Total Production', style: headerStyle),
          ],
        ),
        ...rows.map(
          (row) => TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Text(row.name, style: rowStyle),
              ),
              Text(
                row.rate,
                style: rowStyle.copyWith(
                  color: fttDetailRateColor(row.rate),
                ),
              ),
              Text('${row.result}', style: rowStyle),
              Text('${row.plan}', style: rowStyle),
            ],
          ),
        ),
      ],
    );
  }
}
