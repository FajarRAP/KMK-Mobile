import 'dart:developer';

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kmk/core/enums/enums.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/customer_promise/cost_of_defect_rework_bucket_widget.dart';
import '../widgets/customer_promise/costing_mi_score_bucket_widget.dart';
import '../widgets/customer_promise/first_time_through_bucket_widget.dart';
import '../widgets/customer_promise/on_time_production_bucket_widget.dart';
import '../widgets/customer_promise/sustainability_bucket_widget.dart';
import '../widgets/health_and_safety/accidents_bucket_widget.dart';
import '../widgets/health_and_safety/audit_compliance_bucket_widget.dart';
import '../widgets/health_and_safety/near_miss_bucket_widget.dart';
import '../widgets/manufacturing/cost_vs_budget_bucket_widget.dart';
import '../widgets/manufacturing/production_bucket_widget.dart';
import '../widgets/manufacturing/setting_ratio_bucket_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  late final TabController tabController;
  String startDateStr = '';
  String endDateStr = '';

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);

    // The dashboard will display data from the current week by default (Monday to Sunday)
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));

    final dateFormat = DateFormat('yyyy-MM-dd');
    startDateStr = dateFormat.format(startDate);
    endDateStr = dateFormat.format(endDate);

    log('startDateStr: $startDateStr');
    log('endDateStr: $endDateStr');

    final state = context.read<DashboardBloc>().state;
    if (state is DashboardInitial) {
      context.read<DashboardBloc>().add(
        DashboardGetDefaultSummaryDashboard(
          // params: DashboardParams(
          //   startDate: startDateStr,
          //   endDate: endDateStr,
          //   periodCategory: 'WEEK',
          // ),
          startDate: startDateStr,
          endDate: endDateStr,
          periodCategory: 'WEEK',
        ),
      );
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: BlocListener<DashboardBloc, DashboardState>(
        listener: (context, state) async {
          // Close dialog when state changes (if any open)
          if (Navigator.of(context, rootNavigator: true).canPop()) {
            Navigator.of(context, rootNavigator: true).pop();
          }

          if (state is DashboardGetSummaryDashboardFailure) {
            if (state.errorType == ErrorType.unauthorized) {
              await Flushbar(
                margin: const EdgeInsets.all(8),
                borderRadius: BorderRadius.circular(8),
                flushbarPosition: FlushbarPosition.TOP,
                icon: SvgPicture.asset(AppVectors.alertIcon),
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 0, 14.h),
                backgroundColor: AppColors.notifErrorColor,
                messageText: Text(
                  'Session Ended',
                  style: TextStyle(
                    color: AppColors.neutral100KMKColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.03,
                  ),
                ),
                duration: const Duration(seconds: 2),
              ).show(context);
              if (context.mounted) {
                context.goNamed('login');
              }
            } else if (state.errorType == ErrorType.unexpected) {
              await Flushbar(
                margin: const EdgeInsets.all(8),
                borderRadius: BorderRadius.circular(8),
                flushbarPosition: FlushbarPosition.TOP,
                icon: SvgPicture.asset(AppVectors.alertIcon),
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 0, 14.h),
                backgroundColor: AppColors.notifErrorColor,
                messageText: Text(
                  state.errorMessage,
                  style: TextStyle(
                    color: AppColors.neutral100KMKColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.03,
                  ),
                ),
                duration: const Duration(seconds: 2),
              ).show(context);
            }
          } else if (state is DashboardGetSummaryDashboardLoading) {
            showDialog(
              context: context,
              barrierColor: AppColors.whiteGradientColor.withValues(alpha: 0.3),
              barrierDismissible: false,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 5,
                  color: AppColors.primaryPurple,
                ),
              ),
            );
          }
        },
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(140),
            child: AppBarWidget(
              title: 'Dashboard',
              fontSize: 22.sp,
              startDate: startDateStr,
              endDate: endDateStr,
              onWeeklySubmit: (selectedDateRange) {
                log('selectedDateRange: $selectedDateRange');

                final dateFormat = DateFormat('yyyy-MM-dd');

                setState(() {
                  startDateStr = dateFormat.format(
                    selectedDateRange.startDate!,
                  );
                  endDateStr = dateFormat.format(selectedDateRange.endDate!);
                });

                context.read<DashboardBloc>().add(
                  DashboardGetDefaultSummaryDashboard(
                    // params: DashboardParams(
                    //   startDate: startDateStr,
                    //   endDate: endDateStr,
                    //   periodCategory: 'WEEK',
                    // ),
                    startDate: startDateStr,
                    endDate: endDateStr,
                    periodCategory: 'WEEK',
                  ),
                );
              },
              onMonthlySelectionChanged: (selectedDateRange) {
                log('selectedDateRange: $selectedDateRange');

                final dateFormat = DateFormat('yyyy-MM-dd');

                setState(() {
                  startDateStr = dateFormat.format(
                    selectedDateRange.startDate!,
                  );
                  endDateStr = dateFormat.format(selectedDateRange.endDate!);
                });

                context.read<DashboardBloc>().add(
                  DashboardGetDefaultSummaryDashboard(
                    // params: DashboardParams(
                    //   startDate: startDateStr,
                    //   endDate: endDateStr,
                    //   periodCategory: 'MONTHLY',
                    // ),
                    startDate: startDateStr,
                    endDate: endDateStr,
                    periodCategory: 'MONTHLY',
                  ),
                );
              },
              onCustomSubmit: (selectedDateRange) {
                log('selectedDateRange: $selectedDateRange');

                final dateFormat = DateFormat('yyyy-MM-dd');

                setState(() {
                  startDateStr = dateFormat.format(
                    selectedDateRange.startDate!,
                  );
                  endDateStr = dateFormat.format(selectedDateRange.endDate!);
                });

                context.read<DashboardBloc>().add(
                  DashboardGetDefaultSummaryDashboard(
                    // params: DashboardParams(
                    //   startDate: startDateStr,
                    //   endDate: endDateStr,
                    //   periodCategory: 'DATE',
                    // ),
                    startDate: startDateStr,
                    endDate: endDateStr,
                    periodCategory: 'DATE',
                  ),
                );
              },
            ),
          ),
          body: DefaultTabController(
            initialIndex: 1,
            length: 3,
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 15),
                      buildSectionTabBar(tabController),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ],
              body: TabBarView(
                controller: tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  buildManufacturingGroup(),
                  buildCustomerPromiseGroup(),
                  buildHealthAndSafetyGroup(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSectionTabBar(TabController tabController) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 25),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: TabBar(
        controller: tabController,
        labelStyle: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        physics: const ClampingScrollPhysics(),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        indicator: ShapeDecoration(
          color: AppColors.indicatorTabtColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        unselectedLabelStyle: const TextStyle(
          color: AppColors.softGreyColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: const [
          Tab(text: 'Manufacturing'),
          Tab(text: 'Customer Promise'),
          Tab(text: 'Health & Safety'),
        ],
      ),
    );
  }

  Widget buildManufacturingGroup() {
    return RefreshIndicator(
      color: AppColors.primaryPurple,
      onRefresh: () async {
        context.read<DashboardBloc>().add(
          DashboardGetDefaultSummaryDashboard(
            // params: DashboardParams(
            //   startDate: startDateStr,
            //   endDate: endDateStr,
            //   periodCategory: 'WEEK',
            // ),
            startDate: startDateStr,
            endDate: endDateStr,
            periodCategory: 'WEEK',
          ),
        );
        // await Future.delayed(const Duration(seconds: 1));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
          color: Colors.white,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 15,
            children: [
              Column(
                spacing: 10,
                children: [
                  ProductionBucketWidget(),
                  SettingRatioBucketWidget(),
                  CostVsBudgetBucketWidget(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCustomerPromiseGroup() {
    return RefreshIndicator(
      color: AppColors.primaryPurple,
      onRefresh: () async {
        context.read<DashboardBloc>().add(
          DashboardGetDefaultSummaryDashboard(
            // params: DashboardParams(
            //   startDate: startDateStr,
            //   endDate: endDateStr,
            //   periodCategory: 'WEEK',
            // ),
            startDate: startDateStr,
            endDate: endDateStr,
            periodCategory: 'WEEK',
          ),
        );
        // await Future.delayed(const Duration(seconds: 1));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
          color: Colors.white,
          child: const Column(
            spacing: 10,
            children: [
              FirstTimeThroughBucketWidget(),
              OnTimeProductionBucketWidget(),
              CostOfDefectReworkBucketWidget(),
              SustainabilityBucketWidget(),
              CostingMiScoreCardWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHealthAndSafetyGroup() {
    return RefreshIndicator(
      color: AppColors.primaryPurple,
      onRefresh: () async {
        context.read<DashboardBloc>().add(
          DashboardGetDefaultSummaryDashboard(
            // params: DashboardParams(
            //   startDate: startDateStr,
            //   endDate: endDateStr,
            //   periodCategory: 'WEEK',
            // ),
            startDate: startDateStr,
            endDate: endDateStr,
            periodCategory: 'WEEK',
          ),
        );
        // await Future.delayed(const Duration(seconds: 1));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
          color: Colors.white,
          child: const Column(
            spacing: 10,
            children: [
              AccidentsBucketWidget(),
              NearMissBucketWidget(),
              AuditComplianceBucketWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
