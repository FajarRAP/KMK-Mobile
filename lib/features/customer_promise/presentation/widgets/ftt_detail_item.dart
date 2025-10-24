import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../core/presentation/widgets/animated_linear_progress_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/customer_promise_bloc.dart';

class FTTDetailItem extends StatelessWidget {
  const FTTDetailItem({
    super.key,
    required this.title,
    required this.rate,
    required this.result,
    required this.plan,
  });

  final String title;
  final String rate;
  final num result;
  final num plan;

  @override
  Widget build(BuildContext context) {
    final resultStr = '$result';
    final planStr = '$plan';

    return BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
      buildWhen: (previous, current) =>
          current is FetchFirstTimeThroughCategory,
      builder: (context, state) {
        final color = switch (state) {
          final FetchFirstTimeThroughCategoryLoaded s => MapColorUtil.instance
              .mapColor(
                  rate,
                  s.thresholds.firstWhere((e) =>
                      e.thresholdName.toLowerCase() == 'line contribution')),
          _ => context.colors.greyKMK,
        };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                color: context.colors.onSurface,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.03,
              ),
            ),
            const SizedBox(height: 15),
            // Total
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    rate,
                    style: TextStyle(
                      fontSize: 30,
                      color: color == context.colors.greyKMK
                          ? context.colors.resultTextColor
                          : color,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.03,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    spacing: 5,
                    children: [
                      Text(
                        'A-Grade / Total Production',
                        style: TextStyle(
                          fontSize: 14,
                          color: context.colors.onSurface,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.03,
                        ),
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 225,
                            child: AnimatedLinearProgressIndicator(
                              color: color,
                              result: resultStr,
                              target: planStr,
                            ),
                          ),
                          Text(
                            '${resultStr.toThousandSeparator} / ${planStr.toThousandSeparator}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -0.03,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
