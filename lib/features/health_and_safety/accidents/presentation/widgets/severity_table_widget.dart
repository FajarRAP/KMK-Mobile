import 'package:flutter/material.dart';
import 'package:kmk/common/utils/converter_util.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class SeverityTableWidget extends StatelessWidget {
  final List<Map<String, dynamic>> details;

  const SeverityTableWidget({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 0.7, color: AppColors.borderColor),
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
          _buildTableHeader(),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final detail = details[index];
              return _buildTableRow(
                location: detail['location'],
                medium: detail['medium'],
                serious: detail['serious'],
                fatal: detail['fatality'],
              );
            },
            itemCount: details.length,
          ),
        ],
      ),
    );
  }

  Container _buildTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.greyKMK,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: const Row(
        children: [
          Expanded(child: SizedBox()),
          Expanded(
            child: Text(
              'Medium',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              'Serious',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              'Fatal',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.02,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Container _buildTableRow({
    required String location,
    required int medium,
    required int serious,
    required int fatal,
  }) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(width: 0.7, color: AppColors.borderColor),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Text(
                ConverterUtil.toTitleCase(location),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: AppColors.cellBgColor,
              child: Text(
                medium.toString(),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: AppColors.cellBgColor,
              child: Text(
                serious.toString(),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: AppColors.cellBgColor,
              child: Text(
                fatal.toString(),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
