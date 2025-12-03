import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/error/failure.dart';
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

class _DashboardPageState extends State<DashboardPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final DashboardBloc _dashboardBloc;
  late final AuthBloc _authBloc;
  late final FetchDashboardSummariesMapEvent _fetchDashboardSummariesMapEvent;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _dashboardBloc = context.read<DashboardBloc>();
    _fetchDashboardSummariesMapEvent = FetchDashboardSummariesMapEvent(
      organizationId: _authBloc.user.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      periodCategory: 'monthly',
    );
    _dashboardBloc.add(_fetchDashboardSummariesMapEvent);
  }

  void _onRangePicked(PickerDateRange dateRange, String periodCategory) {
    if (dateRange.startDate == null || dateRange.endDate == null) return;

    _dateFilterBloc.add(
      ChangeDateEvent(
        startDate: dateRange.startDate!,
        endDate: dateRange.endDate!,
      ),
    );

    _dashboardBloc.add(
      _fetchDashboardSummariesMapEvent.copyWith(
        startDate: dateRange.startDate,
        endDate: dateRange.endDate,
        periodCategory: periodCategory,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },
      child: SafeArea(
        top: false,
        child: BlocListener<DashboardBloc, DashboardState>(
          bloc: _dashboardBloc,
          listenWhen: (previous, current) => current is FetchDashboardSummaries,
          listener: (context, state) {
            if (state is FetchDashboardSummariesError &&
                state.failure is! NetworkFailure) {
              dangerFlushbar(state.failure.message).show(context);
            }
          },
          child: Scaffold(
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(140),
              child: AppBarWidget(
                title: 'Dashboard',
                hasSwitch: true,
                hasBackButton: false,
                fontSize: 22.sp,
                onWeeklySubmit: (dateRange) =>
                    _onRangePicked(dateRange, 'weekly'),
                onMonthlySelectionChanged: (dateRange) =>
                    _onRangePicked(dateRange, 'monthly'),
                onCustomSubmit: (dateRange) =>
                    _onRangePicked(dateRange, 'custom'),
              ),
            ),
            body: DefaultTabController(
              initialIndex: 0,
              length: 3,
              child: Column(
                children: [
                  _buildSectionTabBar(),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildManufacturingGroup(),
                        _buildCustomerPromiseGroup(),
                        _buildHealthAndSafetyGroup(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTabBar() {
    return Container(
      height: 40.h,
      margin: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.colors.cardColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(blurRadius: 25, color: Colors.black.withValues(alpha: 0.2)),
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: TabBar(
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
        labelStyle: TextStyle(
          color: Colors.white,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
        physics: const ClampingScrollPhysics(),
        // isScrollable: true,
        tabAlignment: TabAlignment.fill,
        dividerHeight: 0,
        indicator: ShapeDecoration(
          color: context.colors.indicatorTabtColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        unselectedLabelStyle: TextStyle(
          color: context.colors.softGreyColor,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: const [
          // Tab(text: 'Manufacturing', ),
          Tab(child: Text('Manufacturing', textAlign: TextAlign.center)),
          Tab(child: Text('Customer Promise', textAlign: TextAlign.center)),
          Tab(child: Text('Health & Safety', textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  Widget _buildManufacturingGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(
        _fetchDashboardSummariesMapEvent.copyWith(
          startDate: _dateFilterBloc.startDate,
          endDate: _dateFilterBloc.endDate,
        ),
      ),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Container(
          color: context.colors.cardColor,
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.only(bottom: 20),
          child: const Column(
            children: [
              ProductionBucketWidget(),
              SizedBox(height: 10),
              SettingRatioBucketWidget(),
              SizedBox(height: 10),
              CostVsBudgetBucketWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerPromiseGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(
        _fetchDashboardSummariesMapEvent.copyWith(
          startDate: _dateFilterBloc.startDate,
          endDate: _dateFilterBloc.endDate,
        ),
      ),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Container(
          color: context.colors.cardColor,
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.only(bottom: 20),
          child: const Column(
            children: [
              OnTimeProductionBucketWidget(),
              SizedBox(height: 10),
              FirstTimeThroughBucketWidget(),
              SizedBox(height: 10),
              CostOfDefectReworkBucketWidget(),
              SizedBox(height: 10),
              SustainabilityBucketWidget(),
              SizedBox(height: 10),
              CostingMiScoreCardWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHealthAndSafetyGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(
        _fetchDashboardSummariesMapEvent.copyWith(
          startDate: _dateFilterBloc.startDate,
          endDate: _dateFilterBloc.endDate,
        ),
      ),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Container(
          color: context.colors.cardColor,
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.only(bottom: 20),
          child: const Column(
            children: [
              AccidentsBucketWidget(),
              SizedBox(height: 10),
              NearMissBucketWidget(),
              SizedBox(height: 10),
              AuditComplianceBucketWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
