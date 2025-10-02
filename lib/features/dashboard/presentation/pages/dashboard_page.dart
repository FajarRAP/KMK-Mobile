import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/configs/theme/app_colors.dart';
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
  late final FetchDashboardSummariesMapEvent _event;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
    _dateFilterBloc = context.read<DateFilterBloc>();
    _dashboardBloc = context.read<DashboardBloc>();
    _event = FetchDashboardSummariesMapEvent(
      organizationId: _authBloc.user.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      periodCategory: 'WEEKLY',
    );
    _dashboardBloc.add(_event);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) return;

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _dashboardBloc.add(_event.copyWith(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: BlocListener<DashboardBloc, DashboardState>(
        bloc: _dashboardBloc,
        listener: (context, state) {
          if (state is FetchDashboardSummariesError) {
            context.pop();
            dangerFlushbar(state.failure.message).show(context);
          }

          if (state is FetchDashboardSummariesLoading) {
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

          if (state is FetchDashboardSummariesLoaded ||
              state is FetchDashboardSummariesMapLoaded) {
            context.pop();
          }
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
            initialIndex: 0,
            length: 3,
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(child: _buildSectionTabBar()),
              ],
              body: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildManufacturingGroup(),
                  _buildCustomerPromiseGroup(),
                  _buildHealthAndSafetyGroup(),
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
      height: 40,
      margin: const EdgeInsets.all(15),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: cardBoxShadow,
      ),
      child: TabBar(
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

  Widget _buildManufacturingGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(_event),
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(15),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const ProductionBucketWidget(),
            const SizedBox(height: 10),
            const SettingRatioBucketWidget(),
            const SizedBox(height: 10),
            const CostVsBudgetBucketWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerPromiseGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(_event),
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(15),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const FirstTimeThroughBucketWidget(),
            const SizedBox(height: 10),
            const OnTimeProductionBucketWidget(),
            const SizedBox(height: 10),
            const CostOfDefectReworkBucketWidget(),
            const SizedBox(height: 10),
            const SustainabilityBucketWidget(),
            const SizedBox(height: 10),
            const CostingMiScoreCardWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthAndSafetyGroup() {
    return RefreshIndicator(
      onRefresh: () async => _dashboardBloc.add(_event),
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(15),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const AccidentsBucketWidget(),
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
