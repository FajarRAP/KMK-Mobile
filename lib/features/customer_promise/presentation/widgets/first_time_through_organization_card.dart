import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/map_color_util.dart';
import '../../../../common/utils/string_util.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../domain/entities/first_time_through_entity.dart';
import '../bloc/customer_promise_bloc.dart';
import 'first_time_through_item_card_widget.dart';
import 'first_time_through_item_widget.dart';

class FirstTimeThroughOrganizationCard extends StatelessWidget {
  const FirstTimeThroughOrganizationCard({
    super.key,
    required this.firstTimeThrough,
    required this.organizationId,
  });

  final FirstTimeThroughEntity firstTimeThrough;
  final String organizationId;

  @override
  Widget build(BuildContext context) {
    final ftt = firstTimeThrough.firstTimeThrough;
    final bottom = firstTimeThrough.bottom;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.borderColor,
          width: .7.dg,
        ),
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            blurRadius: 50.r,
            offset: const Offset(0, 4),
            color: Colors.black.withValues(alpha: 0.07),
          ),
        ],
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
            buildWhen: (previous, current) => current is FetchFirstTimeThrough,
            builder: (context, state) {
              final color = switch (state) {
                final FetchFirstTimeThroughLoaded s => MapColorUtil.mapColor(
                    ftt.rate,
                    s.thresholds.firstWhere((e) =>
                        e.category.toLowerCase() == 'ftt' &&
                        e.category.toLowerCase() == 'ftt')),
                _ => AppColors.greyKMK,
              };
              return Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  color: color,
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 8.h,
                ),
                child: Text(
                  organizationId,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
            child: Column(
              children: [
                FirstTimeThroughItemWidget(
                  onTap: () {
                    final navigation = StringUtil.parseFTTNavigation(
                      category: 'FTT',
                      dataType: 'FTT',
                    );

                    context.pushNamed(firstTimeThroughDetailRoute, extra: {
                      'organizationId': organizationId,
                      'navigation': navigation,
                    });
                  },
                  qualityReport: ftt,
                  title: 'First Time Through (FTT)',
                ),
                SizedBox(height: 26.h),
                ListView.separated(
                  itemBuilder: (context, innerIndex) =>
                      FirstTimeThroughItemCardWidget(
                    onTap: () {
                      final navigation = StringUtil.parseFTTNavigation(
                        category: 'FTT',
                        dataType: ftt.details[innerIndex].name,
                      );

                      context.pushNamed(firstTimeThroughDetailRoute, extra: {
                        'organizationId': organizationId,
                        'navigation': navigation,
                      });
                    },
                    qualityReportDetail: ftt.details[innerIndex],
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemCount: ftt.details.length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
            child: Column(
              children: [
                FirstTimeThroughItemWidget(
                  onTap: () {
                    final navigation = StringUtil.parseFTTNavigation(
                      category: 'Bottom',
                      dataType: 'FTT',
                    );

                    context.pushNamed(firstTimeThroughDetailRoute, extra: {
                      'organizationId': organizationId,
                      'navigation': navigation,
                    });
                  },
                  qualityReport: bottom,
                  title: 'Bottom',
                ),
                SizedBox(height: 26.h),
                ListView.separated(
                  itemBuilder: (context, innerIndex) =>
                      FirstTimeThroughItemCardWidget(
                    onTap: () {
                      final navigation = StringUtil.parseFTTNavigation(
                        category: 'Bottom',
                        dataType: bottom.details[innerIndex].name,
                      );

                      context.pushNamed(firstTimeThroughDetailRoute, extra: {
                        'organizationId': organizationId,
                        'navigation': navigation,
                      });
                    },
                    qualityReportDetail: bottom.details[innerIndex],
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemCount: bottom.details.length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
