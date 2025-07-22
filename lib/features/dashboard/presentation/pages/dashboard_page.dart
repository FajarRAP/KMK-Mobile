import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/widgets/customer_promise/cost_of_defect_rework_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/customer_promise/costing_mi_score_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/customer_promise/first_time_through_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/customer_promise/on_time_production_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/customer_promise/sustainability_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/health_and_safety/accidents_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/health_and_safety/audit_compliance_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/health_and_safety/near_miss_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/manufacturing/cost_vs_budget_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/manufacturing/production_card_widget.dart';
import 'package:kmk/features/dashboard/presentation/widgets/manufacturing/setting_ratio_card_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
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
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(title: 'Dashboard', fontSize: 22.sp),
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
                buildManufacturingSection(),
                buildCustomerPromiseSection(),
                buildHealthAndSafetySection(),
              ],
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

  Widget buildManufacturingSection() {
    return SingleChildScrollView(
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
                ProductionCardWidget(),
                SettingRatioCardWidget(),
                CostVsBudgetCardWidget(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCustomerPromiseSection() {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.only(bottom: 28),
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
        color: Colors.white,
        child: const Column(
          spacing: 10,
          children: [
            FirstTimeThroughCardWidget(),
            OnTimeProductionCardWidget(),
            CostOfDefectReworkCardWidget(),
            SustainabilityCardWidget(),
            CostingMiScoreCardWidget(),
          ],
        ),
      ),
    );
  }

  Widget buildHealthAndSafetySection() {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.only(bottom: 28),
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
        color: Colors.white,
        child: const Column(
          spacing: 10,
          children: [
            AccidentsCardWidget(),
            NearMissCardWidget(),
            AuditComplianceCardWidget(),
          ],
        ),
      ),
    );
  }
}
