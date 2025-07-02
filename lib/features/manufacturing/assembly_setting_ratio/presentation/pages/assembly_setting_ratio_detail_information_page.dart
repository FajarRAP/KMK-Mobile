import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/line_id_card_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class AssemblySettingRatioDetailInformationPage extends StatelessWidget {
  final String organizationId;
  final String buildingId;
  final Color? colorBucket;

  const AssemblySettingRatioDetailInformationPage({
    super.key,
    required this.organizationId,
    required this.buildingId,
    this.colorBucket,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 10),
        children: [
          Container(
            margin: const EdgeInsets.all(10),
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
                      '$organizationId - $buildingId',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.02,
                      ),
                    ),
                  ),
                ),
                ...List.generate(
                  8,
                  (index) => const LineIdCardWidget(
                    lineId: 'D1 Line F1 A',
                    colorBucket: AppColors.greenKMK,
                    rate: null,
                    result: null,
                    total: null,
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
