import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/utils/formatter_util.dart';
import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../core/error/failure.dart';
import '../bloc/manufacturing_bloc.dart';
import '../utils/cost_budget_util.dart';
import '../widgets/cost_budget_by_category_item_widget.dart';
import '../widgets/item_not_found_widget.dart';

class CostBudgetDetailPage extends StatefulWidget {
  const CostBudgetDetailPage({
    super.key,
    required this.organizationId,
    required this.category,
    required this.startDate,
    required this.endDate,
  });

  final String organizationId, startDate, endDate, category;

  @override
  State<CostBudgetDetailPage> createState() => _CostBudgetDetailPageState();
}

class _CostBudgetDetailPageState extends State<CostBudgetDetailPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final ManufacturingBloc _manufacturingBloc;
  late final GetCostBudgetByCategoryEvent _getCostBudgetByCategoryEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _getCostBudgetByCategoryEvent = GetCostBudgetByCategoryEvent(
      organizationId: widget.organizationId,
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
      category: widget.category,
    );

    _manufacturingBloc.add(_getCostBudgetByCategoryEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _manufacturingBloc.add(_getCostBudgetByCategoryEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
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
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        listener: (context, state) {
          if (state is GetCostBudgetByCategoryFailure) {
            log('failure; ${state.failure}');
            if (state.failure is NotFoundFailure) {
              showCustomSnackbar(context, 'Data Not Found');
            } else {
              showCustomSnackbar(context, state.failure.message);
            }
          }
        },
        builder: (context, state) {
          if (state is GetCostBudgetByCategoryLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is GetCostBudgetByCategoryFailure) {
            return ItemNotFoundWidget(
              organizationId: widget.organizationId,
              category: widget.category,
            );
          } else if (state is GetCostBudgetByCategorySuccess) {
            final costBudgets = state.costBudgets;
            final threshold = state.threshold;

            return LayoutBuilder(
              builder: (context, constraints) {
                return RefreshIndicator(
                  onRefresh: () async => _manufacturingBloc
                      .add(_getCostBudgetByCategoryEvent.copyWith(
                    startDate: _dateFilterBloc.startDate,
                    endDate: _dateFilterBloc.endDate,
                  )),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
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
                                color: context.colors.primaryBackgroundColor,
                                border: Border.all(
                                  color: context.colors.borderColor,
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
                                      color:
                                          CostBudgetUtil.determineBucketColor(
                                        context,
                                        costBudgets,
                                        threshold,
                                      ),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8),
                                      ),
                                    ),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        '${widget.organizationId} - ${FormatterUtil.capitalizeFirstLetter(widget.category)}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  ...costBudgets.isNotEmpty
                                      ? List.generate(costBudgets.length,
                                          (index) {
                                          final costBudget = costBudgets[index];
                                          return CostBudgetByCategoryItemWidget(
                                            costBudget: costBudget,
                                            threshold: threshold,
                                          );
                                        })
                                      : [
                                          ItemNotFoundWidget(
                                            organizationId:
                                                widget.organizationId,
                                            category: widget.category,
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
