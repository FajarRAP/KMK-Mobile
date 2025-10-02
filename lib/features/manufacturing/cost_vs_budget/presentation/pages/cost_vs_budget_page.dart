import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/di/injections.dart';
import '../../../../../core/enums/enums.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../../core/di/injections.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/cost_budget_bloc.dart';
import '../widgets/cost_budget_type_widget.dart';

class CostVsBudgetPage extends StatelessWidget {
  const CostVsBudgetPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final dateBloc = context.read<DateFilterBloc>();

    return BlocProvider(
      create: (context) => injection<CostBudgetBloc>()
        ..add(
          CostBudgetByOrganizationFetched(
            startDate: dateBloc.startDate.toYmdFormat,
            endDate: dateBloc.endDate.toYmdFormat,
            user: authBloc.user,
          ),
        ),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(140),
          child: AppBarWidget(
            title: 'Cost vs Budget',
            hasSwitch: false,
            hasBackButton: true,
            onBackButtonPressed: () => context.pop(context),
          ),
        ),
        body: BlocConsumer<CostBudgetBloc, CostBudgetState>(
          listener: (context, state) {
            if (state is CostBudgetByOrganizationFailure) {
              showCustomSnackbar(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            if (state is CostBudgetByOrganizationLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryPurple,
                ),
              );
            } else if (state is CostBudgetByOrganizationSuccess) {
              final orgId = state.orgId;
              final costBudgetByOrganization = state.costBudgetByOrganization;
              final types = state.costBudgetByOrganization.types;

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
                                children: [
                                  Container(
                                    height: 35.h,
                                    padding: const EdgeInsets.only(left: 12),
                                    decoration: BoxDecoration(
                                      color: switch (
                                          costBudgetByOrganization.color) {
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
                                  // SizedBox(height: 10.h),
                                  ...List.generate(types.length, (index) {
                                    final type = types[index];
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10.w,
                                      ),
                                      child: CostBudgetTypeWidget(
                                        type: type,
                                        onTap: () => context.pushNamed(
                                          'cost-budget-detail',
                                          queryParameters: {
                                            'orgId': orgId,
                                            'category': type.type,
                                            'startDate':
                                                dateBloc.startDate.toYmdFormat,
                                            'endDate':
                                                dateBloc.endDate.toYmdFormat,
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
