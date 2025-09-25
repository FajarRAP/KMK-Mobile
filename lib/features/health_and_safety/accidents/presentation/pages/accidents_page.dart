import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/custom_card_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/di/injections.dart';
import 'package:kmk/core/enums/enums.dart';
import 'package:kmk/core/shared/shared_methods.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/bloc/accidents_bloc.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/severity_status_widget.dart';
import 'package:kmk/features/health_and_safety/accidents/presentation/widgets/severity_table_widget.dart';

import '../../../../auth/presentation/bloc/auth_bloc.dart';

import '../../../../auth/presentation/bloc/auth_bloc.dart';

class AccidentsPage extends StatelessWidget {
  final String startDate;
  final String endDate;

  const AccidentsPage({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    return BlocProvider(
      create: (context) => injection<AccidentsBloc>()
        ..add(
          AccidentsByOrganizationFetched(
            startDate: startDate,
            endDate: endDate,
            user: context.read<AuthBloc>().user,
          ),
        ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Accidents',
            hasSwitch: false,
            hasBackButton: true,
            startDate: startDate,
            endDate: endDate,
            onBackButtonPressed: () => context.pop(context),
          ),
        ),
        body: BlocConsumer<AccidentsBloc, AccidentsState>(
          listener: (context, state) {
            if (state is AccidentsFailure) {
              showCustomSnackbar(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            if (state is AccidentsLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is AccidentsSuccess) {
              final orgId = state.orgId;
              final data = state.data;
              final summary = state.data.summary;

              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(10.w, 20.h, 10.w, 0),
                        child: Column(
                          children: [
                            CustomCardWidget(
                              title: orgId,
                              color: switch (data.color) {
                                ThresholdColor.green => AppColors.greenKMK,
                                ThresholdColor.red => AppColors.redKMK,
                                ThresholdColor.yellow => AppColors.yellowKMK,
                                _ => AppColors.greyKMK,
                              },
                              children: [
                                SeverityStatusWidget(
                                  medium: summary.medium,
                                  serious: summary.serious,
                                  fatality: summary.fatality,
                                ),
                                SeverityTableWidget(
                                  orgId: orgId,
                                  details: summary.details,
                                ),
                              ],
                            ),
                            // const Spacer(),
                            SizedBox(height: 20.h),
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
