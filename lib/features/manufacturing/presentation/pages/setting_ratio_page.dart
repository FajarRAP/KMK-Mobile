import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/app_bar_widget.dart';
import '../../../../common/widgets/footer_widget.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/setting_ratio_by_organization_item_widget.dart';

class SettingRatioPage extends StatefulWidget {
  const SettingRatioPage({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  final String startDate;
  final String endDate;

  @override
  State<SettingRatioPage> createState() => _SettingRatioPageState();
}

class _SettingRatioPageState extends State<SettingRatioPage> {
  late final ManufacturingBloc _manufacturingBloc;
  late final GetSettingRatioByOrganizationEvent _getSettingRatioByK1Event;
  late final GetSettingRatioByOrganizationEvent _getSettingRatioByK6Event;

  @override
  void initState() {
    super.initState();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _getSettingRatioByK1Event = GetSettingRatioByOrganizationEvent(
      organizationId: 'K1',
      startDate: DateTime.parse(widget.startDate),
      endDate: DateTime.parse(widget.endDate),
    );

    _getSettingRatioByK6Event = GetSettingRatioByOrganizationEvent(
      organizationId: 'K6',
      startDate: DateTime.parse(widget.startDate),
      endDate: DateTime.parse(widget.endDate),
    );

    _manufacturingBloc
      ..add(_getSettingRatioByK1Event)
      ..add(_getSettingRatioByK6Event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Assembly Setting Ratio',
          hasSwitch: false,
          hasBackButton: true,
          startDate: widget.startDate,
          endDate: widget.endDate,
          onBackButtonPressed: () => context.pop(context),
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        // listenWhen: (previous, current) =>
        //     current is GetSettingRatioByOrganizationState,
        listener: (context, state) {
          if (state is TokenExpiredState) {
            context.goNamed('login');
          } else if (state is SettingRatioByOrganizationFailure) {
            showCustomSnackbar(context, state.errorMessage);
          }
        },
        buildWhen: (previous, current) =>
            current is GetSettingRatioByOrganizationState,
        builder: (context, state) {
          if (state is SettingRatioByOrganizationLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryPurple,
              ),
            );
          } else if (state is SettingRatioByOrganizationLoaded) {
            final [e1, e2] = state.settingRatioByOrganizations;
            final (settingRatioByK1, settingRatioByK6) =
                e1.organizationId == 'K1' ? (e1, e2) : (e2, e1);
            final [e3, e4] = state.settingRatioThresholds;
            final (k1Threshold, k6Threshold) =
                e3.orgId == 'K1' ? (e3, e4) : (e4, e3);

            return RefreshIndicator(
              color: AppColors.primaryPurple,
              onRefresh: () async {
                _manufacturingBloc
                  ..add(_getSettingRatioByK1Event)
                  ..add(_getSettingRatioByK6Event);
              },
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 20.h,
                    ),
                    sliver: SliverList.list(
                      children: [
                        SettingRatioByOrganizationItemWidget(
                          startDate: widget.startDate,
                          endDate: widget.endDate,
                          organizationId: 'K1',
                          settingRatioByOrganizations: settingRatioByK1,
                          threshold: k1Threshold,
                        ),
                        SizedBox(height: 20.h),
                        SettingRatioByOrganizationItemWidget(
                          startDate: widget.startDate,
                          endDate: widget.endDate,
                          organizationId: 'K6',
                          settingRatioByOrganizations: settingRatioByK6,
                          threshold: k6Threshold,
                        ),
                      ],
                    ),
                  ),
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
          }
          return const SizedBox();
        },
      ),
    );
  }
}
