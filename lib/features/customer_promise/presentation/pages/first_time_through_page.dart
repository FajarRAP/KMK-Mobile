import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../profile/presentation/bloc/profile_bloc.dart' as pb;
import '../bloc/customer_promise_bloc.dart';
import '../widgets/first_time_through_item_card_widget.dart';
import '../widgets/first_time_through_item_widget.dart';

class FirstTimeThroughPage extends StatelessWidget {
  const FirstTimeThroughPage({super.key});

  @override
  Widget build(BuildContext context) {
    final customerPromiseBloc = context.read<CustomerPromiseBloc>();
    final profileBloc = context.read<pb.ProfileBloc>();

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'First Time Through',
          hasSwitch: false,
          hasBackButton: true,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocBuilder<CustomerPromiseBloc, CustomerPromiseState>(
        bloc: customerPromiseBloc
          ..add(FetchFirstTimeThroughEvent(
              organizationId: 'K6',
              startDate: DateTime.now(),
              endDate: DateTime.now())),
        buildWhen: (previous, current) => current is FetchFirstTimeThrough,
        builder: (context, state) {
          if (state is FetchFirstTimeThroughLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchFirstTimeThroughError) {
            return Center(
              child: Text(
                state.message,
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is FetchFirstTimeThroughLoaded) {
            return ListView(
              children: [
                SizedBox(height: 16.w),
                Container(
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
                      Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(10),
                          ),
                          color: AppColors.yellowKMK,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        child: Text(
                          'K1',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 10.h),
                        child: Column(
                          children: [
                            FirstTimeThroughItemWidget(
                              qualityReport:
                                  state.firstTimeThrough.firstTimeThrough,
                              title: 'First Time Through (FTT)',
                            ),
                            SizedBox(height: 26.h),
                            ListView.separated(
                              itemBuilder: (context, innerIndex) =>
                                  FirstTimeThroughItemCardWidget(
                                      qualityReportDetail: state
                                          .firstTimeThrough
                                          .firstTimeThrough
                                          .details[innerIndex]),
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 10.h),
                              itemCount: state.firstTimeThrough.firstTimeThrough
                                  .details.length,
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
                              qualityReport: state.firstTimeThrough.bottom,
                              title: 'Bottom',
                            ),
                            SizedBox(height: 26.h),
                            ListView.separated(
                              itemBuilder: (context, innerIndex) =>
                                  FirstTimeThroughItemCardWidget(
                                      qualityReportDetail: state
                                          .firstTimeThrough
                                          .bottom
                                          .details[innerIndex]),
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 10.h),
                              itemCount:
                                  state.firstTimeThrough.bottom.details.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 27.h),
                const FooterWidget(text: 'KPI Master Plan Footer Information'),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}