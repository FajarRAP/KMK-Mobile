import 'package:flutter/material.dart';

import '../../../../../../common/utils/map_color_util.dart';
import '../../../../../../core/domain/entities/threshold_entity.dart';
import '../../../../../../core/shared/shared_methods.dart';
import '../../../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../../../domain/entities/first_time_through_category_entity.dart';
import '../../../../domain/entities/quality_report_detail_entity.dart';
import 'first_time_through_detail_item.dart';

class FirstTimeThroughDetailCardItemWidget extends StatefulWidget {
  const FirstTimeThroughDetailCardItemWidget({
    super.key,
    required this.title,
    required this.dataType,
    required this.firstTimeThroughCategory,
    required this.threshold,
  });

  final String title;
  final String dataType;
  final FirstTimeThroughCategoryEntity firstTimeThroughCategory;
  final ThresholdEntity threshold;

  String get titleRate => '${this.title} Rate';
  String get formattedDataType => this.dataType.contains('ftt'.toUpperCase())
      ? 'A-Grade'
      : this.dataType.toTrainCase;
  bool get isFTT => this.threshold.thresholdName.toLowerCase() == 'ftt';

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
    const mapColor = MapColorUtil.instance;

    final bucketColor = widget.isFTT
        ? mapColor.mapColor(report.rate, widget.threshold)
        : mapColor.mapDefectRateFTT(context, report.rate, widget.threshold);

    return Container(
      decoration: context.cardDecoration.copyWith(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BucketHeader(title: report.name, bucketColor: bucketColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FirstTimeThroughDetailItem(
                  title: widget.titleRate,
                  dataType: widget.formattedDataType,
                  rate: report.rate,
                  result: report.result,
                  plan: report.plan,
                  rateColor: bucketColor,
                ),
                if (_isTableAppeared)
                  _Table(
                    titleRate: widget.titleRate,
                    dataType: widget.formattedDataType,
                    rows: widget.firstTimeThroughCategory.details,
                    fttDetailRateColor: (rate) => widget.isFTT
                        ? mapColor.mapColor(rate, widget.threshold)
                        : mapColor.mapDefectRateFTT(
                            context,
                            rate,
                            widget.threshold,
                          ),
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
    required this.titleRate,
    required this.dataType,
    required this.rows,
    required this.fttDetailRateColor,
  });

  final String titleRate;
  final String dataType;
  final List<QualityReportDetailEntity> rows;
  final Color Function(String rate) fttDetailRateColor;

  @override
  Widget build(BuildContext context) {
    final headerStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: context.colors.resultTextColor,
    );
    final rowStyle = TextStyle(
      fontSize: 12,
      color: context.colors.resultTextColor,
      fontWeight: FontWeight.w400,
    );

    return Table(
      border: TableBorder(
        bottom: BorderSide(color: context.colors.borderColor, width: .7),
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
            Text(titleRate, style: headerStyle),
            Text(dataType, style: headerStyle),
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
                style: rowStyle.copyWith(color: fttDetailRateColor(row.rate)),
              ),
              Text(row.result.toFormattedString, style: rowStyle),
              Text(row.plan.toFormattedString, style: rowStyle),
            ],
          ),
        ),
      ],
    );
  }
}
