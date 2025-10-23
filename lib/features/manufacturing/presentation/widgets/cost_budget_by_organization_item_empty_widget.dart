import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/formatter_util.dart';
import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/shared/shared_methods.dart';

class CostBudgetByOrganizationItemEmptyWidget extends StatelessWidget {
  const CostBudgetByOrganizationItemEmptyWidget({
    super.key,
    required this.organizationId,
    required this.type,
  });

  final String organizationId, type;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          costBudgetDetailRoute,
          queryParameters: {
            'orgId': organizationId,
            'category': type,
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        decoration: BoxDecoration(
          color: context.colors.cardColor,
          border: Border.all(color: context.colors.borderColor, width: 0.7),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
                blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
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
              decoration: BoxDecoration(
                border: Border(
                  bottom:
                      BorderSide(color: context.colors.borderColor, width: 0.5),
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  FormatterUtil.capitalizeFirstLetter(type),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: context.colors.resultTextColor,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                spacing: 12,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: context.colors.neutral100KMKColor,
                          borderRadius: BorderRadius.circular(6.48.r),
                        ),
                        child: Center(
                            child: switch (type) {
                          'labor' => SvgPicture.asset(
                              AppVectors.laborIcon,
                              width: 30.dg,
                              colorFilter: ColorFilter.mode(
                                context.colors.costBudgetIconColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          'material' => SvgPicture.asset(
                              AppVectors.materialIcon,
                              width: 24.dg,
                              colorFilter: ColorFilter.mode(
                                context.colors.costBudgetIconColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          'overhead' => SvgPicture.asset(
                              AppVectors.overheadIcon,
                              width: 18.dg,
                              colorFilter: ColorFilter.mode(
                                context.colors.costBudgetIconColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          _ => const SizedBox.shrink()
                        }),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'N/A',
                          style: TextStyle(
                            color: context.colors.resultTextColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 20.w),
                      Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 3.h,
                          children: [
                            Text(
                              'Actual / Budget',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: context.colors.resultTextColor,
                              ),
                            ),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                TweenAnimationBuilder<double>(
                                  tween: Tween<double>(
                                    begin: 0.0,
                                    end: 0.0,
                                  ),
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.easeOut,
                                  builder: (context, value, child) {
                                    return LinearProgressIndicator(
                                      backgroundColor:
                                          context.colors.linearProgressBgColor,
                                      minHeight: 14,
                                      borderRadius: BorderRadius.circular(20),
                                      value: value,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        context.colors.greyKMK,
                                      ),
                                    );
                                  },
                                ),
                                Text(
                                  '- / -',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    fontSize: 12.sp,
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
