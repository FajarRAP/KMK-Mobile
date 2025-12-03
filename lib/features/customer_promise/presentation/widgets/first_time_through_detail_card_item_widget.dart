import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/quality_report_detail_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import 'ftt_detail_item.dart';

class FirstTimeThroughDetailCardItemWidget extends StatefulWidget {
  const FirstTimeThroughDetailCardItemWidget({
    super.key,
    required this.firstTimeThroughCategory,
  });

  final FirstTimeThroughCategoryEntity firstTimeThroughCategory;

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
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: cardBoxShadow,
        color: context.colors.cardSurface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
            buildWhen: (previous, current) =>
                current is FetchFirstTimeThroughCategory,
            builder: (context, state) {
              final color = switch (state) {
                final FetchFirstTimeThroughCategoryLoaded s =>
                  MapColorUtil.instance.mapColor(
                      report.rate,
                      s.thresholds.firstWhere((e) =>
                          e.thresholdName.toLowerCase() ==
                          'type contribution')),
                _ => context.colors.greyKMK,
              };

              return Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  color: color,
                ),
                child: Text(
                  report.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 10.h),
            child: Column(
              spacing: 20.h,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FTTDetailItem(
                  title: 'FTT',
                  rate: report.rate,
                  result: report.result,
                  plan: report.plan,
                ),
                if (_isTableAppeared) _buildTable(),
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
                        width: 0.7,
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

  Widget _buildTable() {
    final rows = widget.firstTimeThroughCategory.details;
    final style = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: context.colors.onSurface,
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
              child: Text('Line', style: style),
            ),
            Text('FTT', style: style),
            Text('A-Grade', style: style),
            Text('Total Production', style: style),
          ],
        ),
        ...rows.map(_buildTableRow),
      ],
    );
  }

  TableRow _buildTableRow(QualityReportDetailEntity row) {
    final style = TextStyle(
      fontSize: 12,
      color: context.colors.onSurface,
      fontWeight: FontWeight.w400,
    );

    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Text(row.name, style: style),
        ),
        Text(row.rate, style: style),
        Text('${row.result}', style: style),
        Text('${row.plan}', style: style),
      ],
    );
  }
}
