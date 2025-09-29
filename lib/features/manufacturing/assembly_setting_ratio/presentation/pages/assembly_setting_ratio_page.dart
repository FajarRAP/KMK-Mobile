import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/enums/enums.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../../core/di/injections.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/setting_ratio_bloc.dart';
import '../widgets/setting_ratio_building_widget.dart';

class AssemblySettingRatioPage extends StatelessWidget {
  final String startDate;
  final String endDate;

  const AssemblySettingRatioPage({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    return BlocProvider(
      create: (context) => injection<SettingRatioBloc>()
        ..add(
          SettingRatioByOrganizationFetched(
            startDate: startDate,
            endDate: endDate,
            user: authBloc.user,
          ),
        ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Assembly Setting Ratio',
            hasSwitch: false,
            hasBackButton: true,
            startDate: startDate,
            endDate: endDate,
            onBackButtonPressed: () => context.pop(context),
          ),
        ),
        body: BlocConsumer<SettingRatioBloc, SettingRatioState>(
          listener: (context, state) {
            if (state is SettingRatioByOrganizationFailure) {
              showCustomSnackbar(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            if (state is SettingRatioByOrganizationLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is SettingRatioByOrganizationSuccess) {
              final orgId = state.orgId;
              final settingRatioByOrganization =
                  state.settingRatioByOrganization;
              final buildings = state.settingRatioByOrganization.buildings;

              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 20.h,
                              ),
                              padding: EdgeInsets.only(bottom: 10.h),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: AppColors.borderColor,
                                  width: 0.7,
                                ),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    offset: const Offset(0, 4),
                                    color: Colors.black.withValues(alpha: 0.07),
                                    blurRadius: 50,
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    height: 35,
                                    padding: const EdgeInsets.only(left: 12),
                                    decoration: BoxDecoration(
                                      color: switch (
                                          settingRatioByOrganization.color) {
                                        ThresholdColor.green =>
                                          AppColors.greenKMK,
                                        ThresholdColor.yellow =>
                                          AppColors.yellowKMK,
                                        ThresholdColor.red => AppColors.redKMK,
                                        _ => AppColors.greyKMK,
                                      },
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8),
                                      ),
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        orgId,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  ...List.generate(buildings.length, (index) {
                                    final building = buildings[index];
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      child: SettingRatioBuildingWidget(
                                        building: building,
                                        onTap: () => context.pushNamed(
                                          'setting-ratio-detail',
                                          queryParameters: {
                                            'orgId': orgId,
                                            'building': building.building,
                                            'startDate': startDate,
                                            'endDate': endDate,
                                          },
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            const Spacer(),
                            const FooterWidget(text: '-'),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
