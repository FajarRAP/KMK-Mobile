import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/shared/shared_methods.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/cost_budget_by_organization_empty_widget.dart';
import '../widgets/cost_budget_by_organization_widget.dart';

class CostBudgetPage extends StatefulWidget {
  const CostBudgetPage({
    super.key,
  });

  @override
  State<CostBudgetPage> createState() => _CostBudgetPageState();
}

class _CostBudgetPageState extends State<CostBudgetPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final ManufacturingBloc _manufacturingBloc;
  late final GetCostBudgetByOrganizationEvent _getCostBudgetByOrganizationEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _getCostBudgetByOrganizationEvent = GetCostBudgetByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _manufacturingBloc..add(_getCostBudgetByOrganizationEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _manufacturingBloc
      ..add(_getCostBudgetByOrganizationEvent.copyWith(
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
          title: 'Cost vs Budget',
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
          if (state is GetCostBudgetByOrganizationFailure) {
            if (state.failure is NotFoundFailure) {
              showCustomSnackbar(context, 'Data Not Found');
            } else {
              showCustomSnackbar(context, state.failure.message);
            }
          }
        },
        builder: (context, state) {
          if (state is GetCostBudgetByOrganizationLoading) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (state is GetCostBudgetByOrganizationFailure) {
            return LayoutBuilder(
              builder: (context, constraints) {
                return RefreshIndicator(
                  onRefresh: () async => _manufacturingBloc
                      .add(_getCostBudgetByOrganizationEvent.copyWith(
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
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: Column(
                                spacing: 20.h,
                                children: [
                                  CostBudgetByOrganizationEmptyWidget(
                                    organizationId: 'K1',
                                  ),
                                  CostBudgetByOrganizationEmptyWidget(
                                    organizationId: 'K6',
                                  ),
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
          } else if (state is GetCostBudgetByOrganizationSuccess) {
            final costBudgetsByK1 = state.allCostBudgets['K1'];
            final costBudgetsByK6 = state.allCostBudgets['K6'];
            final thresholdByK1 = state.allThresholds['K1'];
            final thresholdByK6 = state.allThresholds['K6'];

            return LayoutBuilder(
              builder: (context, constraints) {
                return RefreshIndicator(
                  onRefresh: () async => _manufacturingBloc
                      .add(_getCostBudgetByOrganizationEvent.copyWith(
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
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.h),
                              child: Column(
                                spacing: 20.h,
                                children: [
                                  costBudgetsByK1 != null
                                      ? CostBudgetByOrganizationWidget(
                                          organizationId: 'K1',
                                          costBudgets: costBudgetsByK1,
                                          threshold: thresholdByK1!,
                                        )
                                      : CostBudgetByOrganizationEmptyWidget(
                                          organizationId: 'K1'),
                                  costBudgetsByK6 != null
                                      ? CostBudgetByOrganizationWidget(
                                          organizationId: 'K6',
                                          costBudgets: costBudgetsByK6,
                                          threshold: thresholdByK6!,
                                        )
                                      : CostBudgetByOrganizationEmptyWidget(
                                          organizationId: 'K6'),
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
