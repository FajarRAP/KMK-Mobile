import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class DetailItemWidget extends StatelessWidget {
  final String organizationId;
  final String costingCategory;
  final Color colorBucket;
  final String category;

  const DetailItemWidget({
    super.key,
    required this.organizationId,
    required this.costingCategory,
    required this.colorBucket,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 0.5),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                category,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackKMK,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              spacing: 12,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Text(
                          'Actual (\$/Pair)',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackKMK,
                            fontSize: 12,
                          ),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '1.00000',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.blackColor,
                                  fontSize: 20,
                                  letterSpacing: -0.03,
                                ),
                              ),
                              TextSpan(
                                text: '/ 1.0000',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  letterSpacing: -0.03,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'On Budget',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.greenKMK,
                        fontSize: 14,
                        letterSpacing: -0.03,
                      ),
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    LinearProgressIndicator(
                      backgroundColor: AppColors.linearProgressBgColor,
                      minHeight: 14,
                      borderRadius: BorderRadius.circular(20),
                      value: 1,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.greenKMK,
                      ),
                    ),
                    const Text(
                      "100%",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
