import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/data_result_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/domain/enums/metrics.dart';

class OrganizationIdCardWidget extends StatelessWidget {
  final String organizationId;
  final Color colorBucket;
  final String? rate;
  final String? result;
  final String? total;
  final List<Widget> buildings;
  final Metrics metrics;

  const OrganizationIdCardWidget({
    super.key,
    required this.organizationId,
    required this.colorBucket,
    this.rate,
    this.result,
    this.total,
    required this.buildings,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 20, 10, 0),
      padding: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.borderColor, width: 0.7),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 50,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 35,
            padding: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              color: colorBucket,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                organizationId,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          if (metrics != Metrics.costVsBudget) ...[
            const SizedBox(height: 18),
            DataResultWidget(
              padding: const EdgeInsetsGeometry.all(10),
              colorBucket: colorBucket,
              isInsideOrganizationCard: true,
              rate: rate,
              result: result,
              total: total,
            ),
          ],
          ...buildings,
        ],
      ),
    );
  }
}
