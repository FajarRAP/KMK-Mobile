import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/theme/app_colors.dart';

class AccidentsSeverityStatusWidget extends StatelessWidget {
  const AccidentsSeverityStatusWidget({
    super.key,
    required this.medium,
    required this.serious,
    required this.fatality,
  });

  final int medium;
  final int serious;
  final int fatality;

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
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 0.7, color: AppColors.borderColor),
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Medium',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.blackKMK,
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
                        color: AppColors.blackKMK,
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
                        color: AppColors.blackKMK,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.02,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      Text(
                        medium.toString(),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      SvgPicture.asset(
                        medium > 0
                            ? AppVectors.warningIcon
                            : AppVectors.done1Icon,
                        width: 19.5,
                        height: 19.5,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      Text(
                        serious.toString(),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      SvgPicture.asset(
                        serious > 0
                            ? AppVectors.warningIcon
                            : AppVectors.done1Icon,
                        width: 19.5,
                        height: 19.5,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      Text(
                        fatality.toString(),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackKMK,
                        ),
                      ),
                      SvgPicture.asset(
                        fatality > 0
                            ? AppVectors.warningIcon
                            : AppVectors.done1Icon,
                        width: 19.5,
                        height: 19.5,
                      ),
                    ],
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
