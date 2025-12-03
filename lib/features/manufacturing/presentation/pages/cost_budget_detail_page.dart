import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/widgets/data_not_found.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/presentation/widgets/sliver_footer.dart';
import '../../domain/entities/cost_budget_entity.dart';
import '../bloc/manufacturing_bloc.dart';
import '../widgets/cost_budget/L2/cost_budget_by_category_card.dart';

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
          onBackButtonPressed: context.pop,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          title: 'Detail Information',
        ),
      ),
      body: BlocConsumer<ManufacturingBloc, ManufacturingState>(
        buildWhen: (previous, current) => current is CostBudgetByCategoryState,
        listener: (context, state) {
          if (state is GetCostBudgetByCategoryFailure &&
              state.failure is NotFoundFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is GetCostBudgetByCategoryLoading) {
            return const LoadingIndicator();
          }

          if (state is GetCostBudgetByCategorySuccess) {
            return _SuccessWidget(
              organizationId: widget.organizationId,
              category: widget.category,
              costBudgets: state.data.$2,
              threshold: state.data.$1,
            );
          }

          if (state is GetCostBudgetByCategoryFailure) {
            return _NotFoundWidget(
              organizationId: widget.organizationId,
              category: widget.category,
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

class _SuccessWidget extends StatelessWidget {
  const _SuccessWidget({
    required this.organizationId,
    required this.category,
    required this.costBudgets,
    required this.threshold,
  });

  final String organizationId;
  final String category;
  final List<CostBudgetEntity> costBudgets;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetCostBudgetByCategoryEvent(
      organizationId: organizationId,
      category: category,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event),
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
            sliver: SliverToBoxAdapter(
              child: CostBudgetByCategoryCard(
                organizationId: organizationId,
                category: category,
                costBudgets: costBudgets,
                threshold: threshold,
              ),
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}

class _NotFoundWidget extends StatelessWidget {
  const _NotFoundWidget({
    required this.organizationId,
    required this.category,
  });

  final String organizationId;
  final String category;

  @override
  Widget build(BuildContext context) {
    final manufacturingBloc = context.read<ManufacturingBloc>();
    final dateFilterBloc = context.read<DateFilterBloc>();
    final event = GetCostBudgetByCategoryEvent(
      organizationId: organizationId,
      category: category,
      startDate: dateFilterBloc.startDate,
      endDate: dateFilterBloc.endDate,
    );

    return RefreshIndicator(
      onRefresh: () async => manufacturingBloc.add(event),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: DataNotFound(
              title: '${organizationId} - ${category.toTitleCase}',
              message: 'Data Not Found',
            ),
          ),
          const SliverFooter(),
        ],
      ),
    );
  }
}
