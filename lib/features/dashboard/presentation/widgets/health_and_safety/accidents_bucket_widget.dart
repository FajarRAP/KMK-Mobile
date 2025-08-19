import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/utils/number_util.dart';
import 'package:kmk/common/widgets/divider_widget.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/domain/entities/target_entity.dart';
import 'package:kmk/features/dashboard/presentation/widgets/percentage_rate_widget.dart';

import '../../../../../core/enums/enums.dart';
import '../../bloc/dashboard_bloc.dart';
import '../access_locked_widget.dart';

class AccidentsBucketWidget extends StatelessWidget {
  final String startDate;
  final String endDate;

  const AccidentsBucketWidget({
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
              border: Border.all(color: AppColors.borderColor, width: 0.7),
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
                      'Accidents',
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
                            'Medium',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.accidentsMedium,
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
                      SizedBox(height: 10),
                      DividerWidget(),
                      SizedBox(height: 10),
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Serious',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.accidentsSerious,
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
                      SizedBox(height: 10),
                      DividerWidget(),
                      SizedBox(height: 10),
                      Row(
                        spacing: 3,
                        children: [
                          Text(
                            'Fatality',
                            style: TextStyle(
                              color: AppColors.softGreyColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -0.02,
                            ),
                          ),
                          PercentageRateWidget(
                            targetName: TargetName.accidentsFatality,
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
          final canAccessAccidents = state.accessCredentials.accidents;
          final bucketColor = state.calculatedDashboard.accidentsBucket.color;
          final mediumAccidents =
              state.calculatedDashboard.accidentsBucket.mediumAccidents;
          final seriousAccidents =
              state.calculatedDashboard.accidentsBucket.seriousAccidents;
          final fatalityAccidents =
              state.calculatedDashboard.accidentsBucket.fatalityAccidents;

          return GestureDetector(
            onTap: () => canAccessAccidents
                ? context.pushNamed(
                    'accidents',
                    queryParameters: {
                      'startDate': startDate,
                      'endDate': endDate,
                    },
                  )
                : null,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.borderColor, width: 0.7),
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
                            'Accidents',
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
                                  'Medium',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.accidentsMedium,
                                  percentage: mediumAccidents.lastResult,
                                ),
                              ],
                            ),
                            Row(
                              spacing: 5,
                              children: [
                                Text(
                                  mediumAccidents.result,
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                SvgPicture.asset(
                                  NumberUtil.convertStringToInt(
                                            mediumAccidents.result,
                                          ) >
                                          0
                                      ? AppVectors.warningIcon
                                      : AppVectors.done1Icon,
                                  width: 19,
                                  height: 19,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const DividerWidget(),
                            const SizedBox(height: 10),
                            Row(
                              spacing: 3,
                              children: [
                                const Text(
                                  'Serious',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.accidentsSerious,
                                  percentage: seriousAccidents.lastResult,
                                ),
                              ],
                            ),
                            Row(
                              spacing: 5,
                              children: [
                                Text(
                                  seriousAccidents.result,
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                SvgPicture.asset(
                                  NumberUtil.convertStringToInt(
                                            seriousAccidents.result,
                                          ) >
                                          0
                                      ? AppVectors.warningIcon
                                      : AppVectors.done1Icon,
                                  width: 19,
                                  height: 19,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const DividerWidget(),
                            const SizedBox(height: 10),
                            Row(
                              spacing: 3,
                              children: [
                                const Text(
                                  'Fatality',
                                  style: TextStyle(
                                    color: AppColors.softGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                PercentageRateWidget(
                                  targetName: TargetName.accidentsFatality,
                                  percentage: fatalityAccidents.lastResult,
                                ),
                              ],
                            ),
                            Row(
                              spacing: 5,
                              children: [
                                Text(
                                  fatalityAccidents.result,
                                  style: const TextStyle(
                                    color: AppColors.blackKMK,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.02,
                                  ),
                                ),
                                SvgPicture.asset(
                                  NumberUtil.convertStringToInt(
                                            fatalityAccidents.result,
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
                  !canAccessAccidents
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
