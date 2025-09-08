import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/utils/number_util.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

import '../../../../../core/enums/enums.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';

class CostingMiScoreCardWidget extends StatelessWidget {
  final String startDate;
  final String endDate;

  const CostingMiScoreCardWidget({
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
                      'Costing MI Score',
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bronze <80',
                        style: TextStyle(
                          color: AppColors.softGreyColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.02,
                        ),
                      ),
                      Text(
                        '0%',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 42,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (state is DashboardGetSummaryDashboardSuccess) {
          final canAccessMiScore = state.accessCredentials.miScore;
          final bucketColor = state.calculatedDashboard.miScoreBucket.color;
          final miScore = state.calculatedDashboard.miScoreBucket.miScore;

          return GestureDetector(
            onTap: () => canAccessMiScore
                ? context.pushNamed(
                    'costing-mi-score',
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
                            'Costing MI Score',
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) >=
                                    0 &&
                                NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) <=
                                    59)
                              const Text(
                                'Red 0 ~ 59',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              )
                            else if (NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) >=
                                    60 &&
                                NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) <=
                                    69)
                              const Text(
                                'Yellow 60 ~ 69',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              )
                            else if (NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) >=
                                    70 &&
                                NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) <=
                                    84)
                              const Text(
                                'Bronze 70 ~ 84',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              )
                            else if (NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) >=
                                    85 &&
                                NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) <=
                                    94)
                              const Text(
                                'Silver 85 ~ 94',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              )
                            else if (NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) >=
                                    95 &&
                                NumberUtil.convertStringToDouble(
                                      miScore.result,
                                    ) <=
                                    100)
                              const Text(
                                'Gold 95 ~ 100',
                                style: TextStyle(
                                  color: AppColors.softGreyColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.02,
                                ),
                              ),
                            Text(
                              miScore.result,
                              style: const TextStyle(
                                color: AppColors.blackKMK,
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.02,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  !canAccessMiScore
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
