import 'package:flutter/material.dart';

import '../../../../../common/utils/converter_util.dart';
import '../../../../../core/configs/theme/app_colors.dart';

class CategoryItemWidget extends StatelessWidget {
  final String title;
  final String rate;
  final Color colorBucket;

  const CategoryItemWidget({
    super.key,
    required this.title,
    required this.rate,
    required this.colorBucket,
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
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.blackKMK,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 16, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    rate,
                    style: const TextStyle(
                      fontSize: 30,
                      color: AppColors.yellowKMK,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: LinearProgressIndicator(
                    backgroundColor: AppColors.linearProgressBgColor,
                    minHeight: 14,
                    borderRadius: BorderRadius.circular(20),
                    value: ConverterUtil.convertPercetageStringToDouble(rate),
                    valueColor: AlwaysStoppedAnimation<Color>(colorBucket),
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
