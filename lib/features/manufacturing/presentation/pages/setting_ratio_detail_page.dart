import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/setting_ratio_by_building_item_widget.dart';

class SettingRatioDetailPage extends StatefulWidget {
  const SettingRatioDetailPage({
    super.key,
    required this.orgId,
    required this.building,
  });

  final String orgId, building;

  @override
  State<SettingRatioDetailPage> createState() => _SettingRatioDetailPageState();
}

class _SettingRatioDetailPageState extends State<SettingRatioDetailPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final DateFilterBloc _dateFilterBloc;
  late final GetSettingRatioByBuildingEvent _getSettingRatioByBuildingEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _getSettingRatioByBuildingEvent = GetSettingRatioByBuildingEvent(
      organizationId: widget.orgId,
      startDate: _dateFilterBloc.state.startDate!,
      endDate: _dateFilterBloc.state.endDate!,
      building: widget.building,
    );

    _manufacturingBloc..add(_getSettingRatioByBuildingEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _manufacturingBloc
      ..add(_getSettingRatioByBuildingEvent.copyWith(
        startDate: range.startDate,
        endDate: range.endDate,
      ));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          context.goNamed('setting-ratio'),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Detail Information',
            hasSwitch: false,
            hasBackButton: true,
            startDate: _dateFilterBloc.state.startDate!.toYmdFormat,
            endDate: _dateFilterBloc.state.endDate!.toYmdFormat,
            onWeeklySubmit: _onRangePicked,
            onMonthlySelectionChanged: _onRangePicked,
            onCustomSubmit: _onRangePicked,
            onBackButtonPressed: () => context.goNamed('setting-ratio'),
          ),
        ),
        body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
          listenWhen: (previous, current) =>
              current is GetSettingRatioByBuildingState,
          listener: (context, state) {
            if (state is TokenExpiredState) {
              context.goNamed('login');
            } else if (state is SettingRatioByOrganizationFailure) {
              showCustomSnackbar(context, state.errorMessage);
            }
          },
          buildWhen: (previous, current) =>
              current is GetSettingRatioByBuildingState,
          builder: (context, state) {
            if (state is SettingRatioByBuildingLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is SettingRatioByBuildingLoaded) {
              final settingRatioByBuildings = state.settingRatioByBuildings;
              final settingRatioThreshold = state.settingRatioThreshold;

              return RefreshIndicator(
                color: AppColors.primaryPurple,
                onRefresh: () async {
                  _manufacturingBloc..add(_getSettingRatioByBuildingEvent);
                },
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 20.h,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: SettingRatioByBuildingItemWidget(
                            organizationId: widget.orgId,
                            building: widget.building,
                            settingRatioByBuildings: settingRatioByBuildings,
                            threshold: settingRatioThreshold,
                          ),
                        )),
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FooterWidget(
                          text: '-',
                        ),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
