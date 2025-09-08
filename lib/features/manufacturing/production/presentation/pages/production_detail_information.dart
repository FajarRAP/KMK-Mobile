import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/enums/enums.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../../core/di/injections.dart';
import '../bloc/production_bloc.dart';
import '../widgets/production_line_widget.dart';

class ProductionDetailInformation extends StatelessWidget {
  final String orgId;
  final String building;
  final String startDate;
  final String endDate;

  const ProductionDetailInformation({
    super.key,
    required this.orgId,
    required this.building,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injection<ProductionBloc>()
        ..add(
          ProductionByBuildingFetched(
            orgId: orgId,
            building: building,
            startDate: startDate,
            endDate: endDate,
          ),
        ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Detail Information',
            hasSwitch: false,
            hasBackButton: true,
            startDate: startDate,
            endDate: endDate,
            onBackButtonPressed: () => context.pop(context),
          ),
        ),
        body: BlocConsumer<ProductionBloc, ProductionState>(
          listener: (context, state) {
            if (state is ProductionByBuildingFailure) {
              showCustomSnackbar(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            if (state is ProductionByBuildingLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is ProductionByBuildingSuccess) {
              final production = state.production;
              final lines = state.production.lines;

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
                              padding: const EdgeInsets.only(bottom: 10),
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
                                children: [
                                  Container(
                                    height: 35,
                                    padding: const EdgeInsets.only(left: 12),
                                    decoration: BoxDecoration(
                                      color: switch (production.color) {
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
                                        '$orgId - $building',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: -0.02,
                                        ),
                                      ),
                                    ),
                                  ),
                                  ...List.generate(lines.length, (index) {
                                    final line = lines[index];
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      child: ProductionLineWidget(lines: line),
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
