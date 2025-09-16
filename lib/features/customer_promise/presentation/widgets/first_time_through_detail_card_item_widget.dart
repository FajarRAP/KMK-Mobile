import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/first_time_through_category_entity.dart';
import '../../domain/entities/quality_report_detail_entity.dart';
import 'ftt_detail_item_widget.dart';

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
  bool isTableAppeared = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7.dg),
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
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: const BoxDecoration(
              color: AppColors.yellowKMK,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Text(
              widget.firstTimeThroughCategory.report.name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, 10.h, 15.w, 10.h),
            child: Column(
              spacing: 20.h,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FttDetailItemWidget(
                  title: 'FTT',
                  rate: widget.firstTimeThroughCategory.report.rate,
                  result: widget.firstTimeThroughCategory.report.result,
                  plan: widget.firstTimeThroughCategory.report.plan,
                  hasCard: false,
                  isInBuilding: true,
                ),
                if (isTableAppeared) _buildTable(),
                SizedBox(
                  height: 32.h,
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        isTableAppeared = !isTableAppeared;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      overlayColor: AppColors.borderColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                      side: const BorderSide(
                        color: AppColors.primaryIdeasBlue,
                        width: 0.7,
                      ),
                    ),
                    child: Text(
                      isTableAppeared ? 'Hide' : 'View Details',
                      style: const TextStyle(
                        color: AppColors.primaryIdeasBlue,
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
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 0.7),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            height: 33,
            decoration: const BoxDecoration(
              // color: AppColors.greyKMK,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Text(
                    'Line',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackKMK,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'FTT',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackKMK,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'A-Grade',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackKMK,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Text(
                    'Total Production',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackKMK,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
          ListView.builder(
            itemBuilder: (context, index) =>
                _buildRow(widget.firstTimeThroughCategory.details[index]),
            itemCount: widget.firstTimeThroughCategory.details.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
        ],
      ),
    );
  }

  Widget _buildRow(QualityReportDetailEntity row) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(width: 0.5, color: AppColors.borderColor),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                row.name,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.start,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                row.rate,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.start,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                '${row.result}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.start,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                '${row.plan}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.start,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
