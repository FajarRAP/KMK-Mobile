import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/cost_budget_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/cost_budget/L1/cost_budget_by_organization_card.dart';

class CostBudgetPage extends StatefulWidget {
  const CostBudgetPage({super.key});

  @override
  State<CostBudgetPage> createState() => _CostBudgetPageState();
}

class _CostBudgetPageState extends State<CostBudgetPage> {
  late final DateFilterBloc _dateFilterBloc;
  late final ManufacturingBloc _manufacturingBloc;
  late final GetCostBudgetByOrganizationEvent _event;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _manufacturingBloc = context.read<ManufacturingBloc>();

    _event = GetCostBudgetByOrganizationEvent(
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _manufacturingBloc.add(_event);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          onBackButtonPressed: context.pop,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          title: 'Cost vs Budget',
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        buildWhen: (previous, current) =>
            current is CostBudgetByOrganizationState,
        listener: (context, state) {
          if (state is GetCostBudgetByOrganizationFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          return switch (state) {
            GetCostBudgetByOrganizationLoading _ => const LoadingIndicator(),
            GetCostBudgetByOrganizationSuccess(:final datas) =>
              _SuccessWidget(datas: datas),
            GetCostBudgetByOrganizationFailure(:final failure)
                when failure is NotFoundFailure =>
              const _NotFoundWidget(),
            _ => const SizedBox(),
          };
        },
      ),
    );
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDateEvent(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _manufacturingBloc.add(_event.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({required this.datas});

  final List<(ThresholdEntity, List<CostBudgetEntity>)> datas;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetCostBudgetByOrganizationEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event.copyWith(
        startDate: dateFilterBloc.startDate,
        endDate: dateFilterBloc.endDate,
      )),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) => CostBudgetByOrganizationCard(
                organizationId: Constants.organizationIds[index],
                costBudgets: datas[index].$2,
                threshold: datas[index].$1,
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(text: '-'),
        ],
      ),
    );
  }
}

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget();

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetCostBudgetByOrganizationEvent(
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );
    final costBudgets = [
      CostBudgetEntity.empty('labor'),
      CostBudgetEntity.empty('material'),
      CostBudgetEntity.empty('overhead'),
    ];

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event.copyWith(
        startDate: dateFilterBloc.startDate,
        endDate: dateFilterBloc.endDate,
      )),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            sliver: SliverList.separated(
              itemBuilder: (context, index) => CostBudgetByOrganizationCard(
                organizationId: Constants.organizationIds[index],
                costBudgets: costBudgets,
                threshold: ThresholdEntity.empty(),
              ),
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: Constants.organizationIds.length,
            ),
          ),
          const SliverFooter(text: '-'),
        ],
      ),
    );
  }
}
