import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/domain/entities/target_entity.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';
import 'package:kmk/features/health_and_safety/critical_near_miss/features/critial_near_miss/presentation/pages/critical_near_miss_page.dart';

import '../../../../../common/utils/number_util.dart';
import '../../../domain/entities/treshold_entity.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';

class NearMissBucketWidget extends StatelessWidget {
  const NearMissBucketWidget({super.key});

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
                  offset: const Offset(0, 5),
                  color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
                  blurRadius: 30,
                ),
                BoxShadow(
                  color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
                  blurRadius: 20,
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
                      'Near Miss',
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
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Total Case',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.nearmiss,
                            percentage: '0',
                          ),
                        ],
                      ),
                      Text(
                        'N/A',
                        style: TextStyle(
                          color: AppColors.blackKMK,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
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
          final canAccessNearMiss = state.accessCredentials.nearmiss;
          final bucketColor = state.calculatedDashboard.nearMissBucket.color;
          final criticalNearMiss =
              state.calculatedDashboard.nearMissBucket.criticalNearMiss;

          return GestureDetector(
            onTap: () => canAccessNearMiss
                ? Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CriticalNearMissPage(),
                    ),
                  )
                : null,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.8),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 5),
                    color: AppColors.greyShadow1Color.withValues(alpha: 0.2),
                    blurRadius: 30,
                  ),
                  BoxShadow(
                    color: AppColors.greyShadow2Color.withValues(alpha: 0.25),
                    blurRadius: 20,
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
                            TresholdColor.green => AppColors.greenKMK,
                            TresholdColor.red => AppColors.redKMK,
                            TresholdColor.yellow => AppColors.yellowKMK,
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
                            'Near Miss',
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
                            Row(
                              spacing: 3,
                              children: [
                                const Text(
                                  'Total Case',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.nearmiss,
                                  percentage: criticalNearMiss.lastResult,
                                ),
                              ],
                            ),
                            Row(
                              spacing: 4,
                              children: [
                                Text(
                                  criticalNearMiss.result,
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                SvgPicture.asset(
                                  NumberUtil.convertStringToInt(
                                            criticalNearMiss.result,
                                          ) >
                                          0
                                      ? AppVectors.warningIcon
                                      : AppVectors.done1Icon,
                                  width: 19,
                                  height: 19,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  !canAccessNearMiss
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
