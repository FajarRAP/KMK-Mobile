import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/enums/enums.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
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
  late final TabController _tabController;
  late final DateFilterBloc _dateFilterBloc;
  late final DashboardBloc _dashboardBloc;
  late final AuthBloc _authBloc;
  late final FetchDashboardSummariesEvent _event;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
    _tabController = TabController(length: 3, vsync: this);

    _dateFilterBloc = context.read<DateFilterBloc>();
    _dashboardBloc = context.read<DashboardBloc>();
    _event = FetchDashboardSummariesEvent(
      organizationId: _authBloc.user.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      periodCategory: 'WEEKLY',
    );
    _dashboardBloc.add(_event);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onRangePicked(PickerDateRange range) {
    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _dashboardBloc.add(DashboardGetDefaultSummaryDashboard(
      startDate: range.startDate!.toYmdFormat,
      endDate: range.endDate!.toYmdFormat,
      userAccess: context.read<AuthBloc>().user.access,
    ));
  }

  Widget buildSectionTabBar() {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: cardBoxShadow,
      ),
      child: TabBar(
        controller: _tabController,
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

  // Widget buildManufacturingGroup() {
  //   return RefreshIndicator(
  //     color: AppColors.primaryPurple,
  //     onRefresh: () async {
  //       context.read<DashboardBloc>().add(
  //             DashboardGetDefaultSummaryDashboard(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.endDate.toYmdFormat,
  //               userAccess: context.read<AuthBloc>().user.access,
  //             ),
  //           );
  //     },
  //     child: SingleChildScrollView(
  //       physics: const AlwaysScrollableScrollPhysics(
  //         parent: ClampingScrollPhysics(),
  //       ),
  //       child: Container(
  //         margin: const EdgeInsets.only(bottom: 28),
  //         padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
  //         color: Colors.white,
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           spacing: 15,
  //           children: [
  //             Column(
  //               spacing: 10,
  //               children: [
  //                 ProductionBucketWidget(
  //                   startDate: _dateFilterBloc.startDate.toYmdFormat,
  //                   endDate: _dateFilterBloc.endDate.toYmdFormat,
  //                 ),
  //                 const SettingRatioBucketWidget(),
  //                 CostVsBudgetBucketWidget(
  //                   startDate: _dateFilterBloc.startDate.toYmdFormat,
  //                   endDate: _dateFilterBloc.endDate.toYmdFormat,
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget buildCustomerPromiseGroup() {
  //   return RefreshIndicator(
  //     color: AppColors.primaryPurple,
  //     onRefresh: () async {
  //       context.read<DashboardBloc>().add(
  //             DashboardGetDefaultSummaryDashboard(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //               userAccess: context.read<AuthBloc>().user.access,
  //             ),
  //           );
  //     },
  //     child: SingleChildScrollView(
  //       physics: const AlwaysScrollableScrollPhysics(
  //         parent: ClampingScrollPhysics(),
  //       ),
  //       child: Container(
  //         margin: const EdgeInsets.only(bottom: 28),
  //         padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
  //         color: Colors.white,
  //         child: Column(
  //           spacing: 10,
  //           children: [
  //             const FirstTimeThroughBucketWidget(),
  //             OnTimeProductionBucketWidget(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //             ),
  //             CostOfDefectReworkBucketWidget(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //             ),
  //             SustainabilityBucketWidget(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //             ),
  //             CostingMiScoreCardWidget(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //             ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget buildHealthAndSafetyGroup() {
  //   return RefreshIndicator(
  //     color: AppColors.primaryPurple,
  //     onRefresh: () async {
  //       context.read<DashboardBloc>().add(
  //             DashboardGetDefaultSummaryDashboard(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //               userAccess: context.read<AuthBloc>().user.access,
  //             ),
  //           );
  //     },
  //     child: SingleChildScrollView(
  //       physics: const AlwaysScrollableScrollPhysics(
  //         parent: ClampingScrollPhysics(),
  //       ),
  //       child: Container(
  //         margin: const EdgeInsets.only(bottom: 28),
  //         padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
  //         color: Colors.white,
  //         child: Column(
  //           spacing: 10,
  //           children: [
  //             AccidentsBucketWidget(
  //               startDate: _dateFilterBloc.startDate.toYmdFormat,
  //               endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
  //             ),
  //             const NearMissBucketWidget(),
  //             const AuditComplianceBucketWidget(),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: BlocListener<DashboardBloc, DashboardState>(
        bloc: _dashboardBloc..add(_event),
        listener: (context, state) async {
          if (state is FetchDashboardSummariesError) {
            dangerFlushbar(state.failure.message).show(context);
          }

          if (state is FetchDashboardSummariesLoading) {
            await showDialog(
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

          if (state is FetchDashboardSummariesLoaded) {
            context.pop();
          }

          // if (state is DashboardGetSummaryDashboardFailure) {
          //   context.pop();
          //   if (state.type == ErrorType.unauthorized) {
          //     await showCustomSnackbar(context, 'Session Ended');
          //     if (context.mounted) {
          //       context.goNamed('login');
          //     }
          //   } else if (state.type == ErrorType.unexpected) {
          //     await showCustomSnackbar(context, state.errorMessage);
          //   }
          // } else if (state is DashboardGetSummaryDashboardLoading) {
          //   await showDialog(
          //     context: context,
          //     barrierColor: AppColors.whiteGradientColor.withValues(alpha: 0.3),
          //     barrierDismissible: false,
          //     builder: (context) => const Center(
          //       child: CircularProgressIndicator(
          //         strokeWidth: 5,
          //         color: AppColors.primaryPurple,
          //       ),
          //     ),
          //   );
          // } else if (state is DashboardGetSummaryDashboardSuccess) {
          //   context.pop();
          // }
        },
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(140),
            child: AppBarWidget(
              title: 'Dashboard',
              fontSize: 22.sp,
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
              onWeeklySubmit: _onRangePicked,
              onMonthlySelectionChanged: _onRangePicked,
              onCustomSubmit: _onRangePicked,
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
                      buildSectionTabBar(),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ],
              body: TabBarView(
                controller: _tabController,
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

    return SafeArea(
      top: false,
      child: BlocListener<DashboardBloc, DashboardState>(
        listener: (context, state) async {
          if (state is DashboardGetSummaryDashboardFailure) {
            context.pop();
            if (state.type == ErrorType.unauthorized) {
              await showCustomSnackbar(context, 'Session Ended');
              if (context.mounted) {
                context.goNamed('login');
              }
            } else if (state.type == ErrorType.unexpected) {
              await showCustomSnackbar(context, state.errorMessage);
            }
          } else if (state is DashboardGetSummaryDashboardLoading) {
            await showDialog(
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
          } else if (state is DashboardGetSummaryDashboardSuccess) {
            context.pop();
          }
        },
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(140),
            child: AppBarWidget(
              title: 'Dashboard',
              fontSize: 22.sp,
              startDate: _dateFilterBloc.state.startDate?.toYmdFormat ?? 'null',
              endDate: _dateFilterBloc.state.endDate?.toYmdFormat ?? 'null',
              onWeeklySubmit: _onRangePicked,
              onMonthlySelectionChanged: _onRangePicked,
              onCustomSubmit: _onRangePicked,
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
                      buildSectionTabBar(),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ],
              body: TabBarView(
                controller: _tabController,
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

  Widget buildManufacturingGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(_event),
      child: Container(
        color: Colors.white,
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const SizedBox(height: 15),
            const ProductionBucketWidget(),
            const SizedBox(height: 10),
            const SettingRatioBucketWidget(),
            const SizedBox(height: 10),
            CostVsBudgetBucketWidget(
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget buildCustomerPromiseGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(_event),
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(15),
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const FirstTimeThroughBucketWidget(),
            const SizedBox(height: 10),
            OnTimeProductionBucketWidget(
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
            ),
            const SizedBox(height: 10),
            CostOfDefectReworkBucketWidget(
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
            ),
            const SizedBox(height: 10),
            SustainabilityBucketWidget(
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
            ),
            const SizedBox(height: 10),
            CostingMiScoreCardWidget(
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHealthAndSafetyGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(_event),
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            AccidentsBucketWidget(
              startDate: _dateFilterBloc.startDate.toYmdFormat,
              endDate: _dateFilterBloc.endDate.toYmdFormat,
            ),
            const SizedBox(height: 10),
            const NearMissBucketWidget(),
            const SizedBox(height: 10),
            const AuditComplianceBucketWidget(),
          ],
        ),
      ),
    );
  }
}
