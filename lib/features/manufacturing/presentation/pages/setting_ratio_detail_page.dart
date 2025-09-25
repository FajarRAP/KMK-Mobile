import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/setting_ratio_by_building_item_widget.dart';

class SettingRatioDetailPage extends StatefulWidget {
  const SettingRatioDetailPage({
    super.key,
    required this.orgId,
    required this.building,
    required this.startDate,
    required this.endDate,
  });

  final String orgId;
  final String building;
  final String startDate;
  final String endDate;

  @override
  State<SettingRatioDetailPage> createState() => _SettingRatioDetailPageState();
}

class _SettingRatioDetailPageState extends State<SettingRatioDetailPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final GetSettingRatioByBuildingEvent _getSettingRatioByBuildingEvent;

  @override
  void initState() {
    super.initState();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _getSettingRatioByBuildingEvent = GetSettingRatioByBuildingEvent(
      organizationId: widget.orgId,
      startDate: DateTime.parse(widget.startDate),
      endDate: DateTime.parse(widget.endDate),
      building: widget.building,
    );

    _manufacturingBloc..add(_getSettingRatioByBuildingEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
          startDate: widget.startDate,
          endDate: widget.endDate,
          onBackButtonPressed: () => context.pop(context),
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
                          startDate: widget.startDate,
                          endDate: widget.endDate,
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
    );
  }
}
