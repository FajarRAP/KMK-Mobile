import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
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
  late final TabController tabController;
  late final DateFilterBloc _dateFilterBloc;
  late final DashboardBloc _dashboardBloc;
  late final AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
    tabController = TabController(length: 3, vsync: this);

    _dateFilterBloc = context.read<DateFilterBloc>();
    _dashboardBloc = context.read<DashboardBloc>();

    _dashboardBloc.add(DashboardGetDefaultSummaryDashboard(
      organizationId: 'KMK',
      startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
      endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
      periodCategory: 'WEEK',
      userAccess: _authBloc.user.access,
    ));
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void _onRangePicked(PickerDateRange range) {
    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _dashboardBloc.add(DashboardGetDefaultSummaryDashboard(
      organizationId: 'KMK',
      startDate: range.startDate!.toYmdFormat,
      endDate: range.endDate!.toYmdFormat,
      periodCategory: 'WEEK',
      userAccess: context.read<AuthBloc>().user.access,
    ));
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
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.2), blurRadius: 25.r),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10.r,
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
                organizationId: 'KMK',
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
                periodCategory: 'WEEK',
                userAccess: context.read<AuthBloc>().user.access,
              ),
            );
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: ClampingScrollPhysics(),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 15,
            children: [
              Column(
                spacing: 10,
                children: [
                  ProductionBucketWidget(
                    startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                    endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
                  ),
                  const SettingRatioBucketWidget(),
                  CostVsBudgetBucketWidget(
                    startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                    endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
                  ),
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
                organizationId: 'KMK',
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
                periodCategory: 'WEEK',
                userAccess: context.read<AuthBloc>().user.access,
              ),
            );
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: ClampingScrollPhysics(),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
          color: Colors.white,
          child: Column(
            spacing: 10,
            children: [
              const FirstTimeThroughBucketWidget(),
              OnTimeProductionBucketWidget(
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
              ),
              CostOfDefectReworkBucketWidget(
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
              ),
              SustainabilityBucketWidget(
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
              ),
              CostingMiScoreCardWidget(
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
              ),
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
                organizationId: 'KMK',
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
                periodCategory: 'WEEK',
                userAccess: context.read<AuthBloc>().user.access,
              ),
            );
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: ClampingScrollPhysics(),
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 28),
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
          color: Colors.white,
          child: Column(
            spacing: 10,
            children: [
              AccidentsBucketWidget(
                startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
                endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
              ),
              const NearMissBucketWidget(),
              const AuditComplianceBucketWidget(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
}
