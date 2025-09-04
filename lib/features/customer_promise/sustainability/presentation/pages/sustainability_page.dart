import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../../core/di/injections.dart';
import '../bloc/sustainability_bloc.dart';
import '../widgets/organization_card_widget.dart';

class SustainabilityPage extends StatelessWidget {
  final String startDate;
  final String endDate;

  const SustainabilityPage({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => injection<SustainabilityBloc>()
        ..add(
          SustainabilityGetDataByOrganization(
            startDate: startDate,
            endDate: endDate,
          ),
        ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Sustainability',
            hasSwitch: false,
            hasBackButton: true,
            startDate: startDate,
            endDate: endDate,
            onBackButtonPressed: () => context.pop(context),
          ),
        ),
        body: BlocConsumer<SustainabilityBloc, SustainabilityState>(
          listener: (context, state) {
            if (state is SustainabilityFailure) {
              log('error message: ${state.message}');
              showCustomSnackbar(context, state.message);
            }
          },
          builder: (context, state) {
            if (state is SustainabilityLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is SustainabilitySuccess) {
              final data = state.data;
              log('data sustain: $data');

              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            SizedBox(height: 20.h),
                            OrganizationCardWidget(data: data),
                            SizedBox(height: 19.h),
                            const Spacer(),
                            const FooterWidget(
                              text: 'KPI Master Plan Footer Information',
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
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
