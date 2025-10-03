import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/utils/formatter_util.dart';
import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/enums/enums.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../bloc/cost_budget_bloc.dart';
import '../widgets/cost_budget_detail_type_widget.dart';
import '../widgets/item_not_found_widget.dart';

class CostVsBudgetDetailInformationPage extends StatelessWidget {
  const CostVsBudgetDetailInformationPage({
    super.key,
    required this.orgId,
    required this.category,
    required this.startDate,
    required this.endDate,
  });

  final String orgId;
  final String category;
  final String startDate;
  final String endDate;

  @override
  Widget build(BuildContext context) {
    final dateBloc = context.read<DateFilterBloc>();
    final costBudgetBloc = context.read<CostBudgetBloc>();
    final event = CostBudgetByCategoryFetched(
      orgId: orgId,
      category: category,
      startDate: startDate,
      endDate: endDate,
    );

    void _onRangePicked(PickerDateRange range) {
      if (range.startDate == null || range.endDate == null) {
        return;
      }

      dateBloc.add(ChangeDate(
        startDate: range.startDate!,
        endDate: range.endDate!,
      ));

      costBudgetBloc.add(event.copyWith(
        startDate: range.startDate!.toYmdFormat,
        endDate: range.endDate!.toYmdFormat,
      ));
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Detail Information',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<CostBudgetBloc, CostBudgetState>(
        bloc: costBudgetBloc..add(event),
        listener: (context, state) {
          if (state is CostBudgetByCategoryFailure) {
            showCustomSnackbar(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          if (state is CostBudgetByCategoryLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is CostBudgetByCategorySuccess) {
            final costBudgetByCategory = state.costBudgetByCategory;
            final types = state.costBudgetByCategory.types;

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
                            margin: const EdgeInsets.fromLTRB(10, 20, 10, 20),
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
                                    color: switch (costBudgetByCategory.color) {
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
                                      '$orgId - ${FormatterUtil.capitalizeFirstLetter(category)}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                                ...types.isNotEmpty
                                    ? List.generate(types.length, (index) {
                                        final type = types[index];
                                        return CostBudgetDetailTypeWidget(
                                          type: type,
                                        );
                                      })
                                    : [
                                        ItemNotFoundWidget(
                                          organizationId: orgId,
                                          category: category,
                                        ),
                                      ],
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
    );
  }
}
