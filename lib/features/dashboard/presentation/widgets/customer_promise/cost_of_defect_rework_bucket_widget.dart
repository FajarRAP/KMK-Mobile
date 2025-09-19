import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/utils/number_util.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/domain/entities/target_entity.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';

import '../../../../../core/enums/enums.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';

class CostOfDefectReworkBucketWidget extends StatelessWidget {
  final String startDate;
  final String endDate;

  const CostOfDefectReworkBucketWidget({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state is DashboardGetSummaryDashboardLoading ||
            state is DashboardGetSummaryDashboardFailure) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.borderColor, width: 0.8),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, 4),
                  color: AppColors.blackShadowColor.withValues(alpha: 0.07),
                  blurRadius: 100,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 25,
                  padding: const EdgeInsets.only(left: 12),
                  decoration: const BoxDecoration(
                    color: AppColors.greyKMK,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Cost of Defect/Rework',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: 3,
                            children: [
                              Text(
                                'Rate',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              ),
                              PercentageRateWidget(
                                targetName: TargetName.concp,
                                percentage: '0%',
                              ),
                            ],
                          ),
                          Text(
                            'N/A',
                            style: TextStyle(
                              color: AppColors.blackKMK,
                              fontSize: 36,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.02,
                            ),
                          ),
                        ],
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '\$0.0000',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.blackColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                            TextSpan(
                              text: ' / \$0.0000',
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: AppColors.softGreyColor,
                                fontSize: 14,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'On Budget',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.02,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (state is DashboardGetSummaryDashboardSuccess) {
          final canAcessConcp = state.accessCredentials.concp;
          final bucketColor = state.calculatedDashboard.concpBucket.color;
          final concp = state.calculatedDashboard.concpBucket.concp;

          return GestureDetector(
            onTap: () => canAcessConcp
                ? context.pushNamed(
                    'cost-of-defect',
                    queryParameters: {
                      'startDate': startDate,
                      'endDate': endDate,
                    },
                  )
                : null,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.8),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    color: AppColors.blackShadowColor.withValues(alpha: 0.07),
                    blurRadius: 100,
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 25,
                        padding: const EdgeInsets.only(left: 12),
                        decoration: BoxDecoration(
                          color: switch (bucketColor) {
                            ThresholdColor.green => AppColors.greenKMK,
                            ThresholdColor.red => AppColors.redKMK,
                            ThresholdColor.yellow => AppColors.yellowKMK,
                            _ => AppColors.greyKMK,
                          },
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Cost of Defect/Rework',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  spacing: 3,
                                  children: [
                                    const Text(
                                      'Rate',
                                      style: TextStyle(
                                        color: AppColors.softGreyColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                    PercentageRateWidget(
                                      targetName: TargetName.concp,
                                      percentage: concp.lastResult,
                                    ),
                                  ],
                                ),
                                Text(
                                  concp.rate,
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 36,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '\$${concp.result}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.blackColor,
                                        fontSize: 14,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                    TextSpan(
                                      text: ' / \$${concp.target}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.softGreyColor,
                                        fontSize: 14,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Text(
                              NumberUtil.convertStringToDouble(concp.result) >
                                      NumberUtil.convertStringToDouble(
                                        concp.target,
                                      )
                                  ? 'Over Budget'
                                  : 'On Budget',
                              style: TextStyle(
                                color: NumberUtil.convertStringToDouble(
                                          concp.result,
                                        ) >
                                        NumberUtil.convertStringToDouble(
                                          concp.target,
                                        )
                                    ? AppColors.redKMK
                                    : AppColors.greenKMK,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  !canAcessConcp
                      ? const AccessLockedWidget()
                      : const SizedBox.shrink(),
                ],
              ),
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}
