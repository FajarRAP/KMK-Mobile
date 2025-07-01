import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/manufacturing/production/presentation/widgets/data_result_widget.dart';

class LineIdCardWidget extends StatelessWidget {
  final String lineId;
  final Color colorBucket;

  const LineIdCardWidget({
    super.key,
    required this.lineId,
    required this.colorBucket,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 10, top: 10, right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 25,
            padding: const EdgeInsets.only(left: 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                lineId,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.02,
                ),
              ),
            ),
          ),
          DataResultWidget(
            padding: const EdgeInsetsGeometry.fromLTRB(14, 25, 20, 17),
            rate: '100%',
            isInsideOrganizationCard: false,
            colorBucket: colorBucket,
            result: '100',
            total: '100',
          ),
        ],
      ),
    );
  }
}
