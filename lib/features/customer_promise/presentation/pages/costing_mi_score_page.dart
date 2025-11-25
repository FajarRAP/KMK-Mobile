import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../dashboard/presentation/widgets/bucket_header.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../bloc/customer_promise_bloc.dart';

class CostingMiScorePage extends StatefulWidget {
  const CostingMiScorePage({super.key});

  @override
  State<CostingMiScorePage> createState() => _CostingMiScorePageState();
}

class _CostingMiScorePageState extends State<CostingMiScorePage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CustomerPromiseBloc _customerPromiseBloc;
  late final FetchCostingMiScoreEvent _fetchCostingMiScoreEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _customerPromiseBloc = context.read<CustomerPromiseBloc>();

    _fetchCostingMiScoreEvent = FetchCostingMiScoreEvent(
      organizationId: 'K1',
      startDate: _dateFilterBloc.startDate,
      endDate: _dateFilterBloc.endDate,
    );

    _customerPromiseBloc.add(_fetchCostingMiScoreEvent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Costing MI Score',
          hasSwitch: false,
          hasBackButton: true,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: context.pop,
        ),
      ),
      body: BlocConsumer<CustomerPromiseBloc, CustomerPromiseState>(
        buildWhen: (previous, current) => current is FetchCostingMiScoreState,
        listener: (context, state) {
          if (state is FetchCostingMiScoreFailure) {
            dangerFlushbar(state.failure.message).show(context);
          }
        },
        builder: (context, state) {
          if (state is FetchCostingMiScoreLoading) {
            return const LoadingIndicator();
          }

          if (state is FetchCostingMiScoreSuccess) {
            final costingMiScores = state.costingMiScores;
            final threshold = state.threshold;
            final color = state.thresholds.isNotEmpty
                ? MapColorUtil.instance.mapColor(state.totalScore, threshold)
                : context.colors.greyKMK;

            return RefreshIndicator(
              onRefresh: () async =>
                  _customerPromiseBloc.add(_fetchCostingMiScoreEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: context.cardDecoration,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          BucketHeader(
                            bucketColor: color,
                            title: 'Costing (${costingMiScores.first.month})',
                          ),
                          _Table(
                            miScores: state.costingMiScores,
                            totalScore: state.totalScore,
                            threshold: threshold,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FooterWidget(text: '-'),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is FetchCostingMiScoreFailure &&
              state.failure is NotFoundFailure) {
            return RefreshIndicator(
              onRefresh: () async =>
                  _customerPromiseBloc.add(_fetchCostingMiScoreEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: context.cardDecoration,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          const BucketHeader(title: 'Costing'),
                          _EmptyTable(message: state.failure.message),
                        ],
                      ),
                    ),
                  ),
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FooterWidget(text: '-'),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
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

    _customerPromiseBloc.add(_fetchCostingMiScoreEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}

class _EmptyTable extends StatelessWidget {
  const _EmptyTable({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 10,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Text('Name', style: context.headerStyle),
              ),
              Expanded(
                child: Text('Weight', style: context.headerStyle),
              ),
              Expanded(
                child: Text('Score', style: context.headerStyle),
              ),
              Expanded(
                child: Text('Final Score', style: context.headerStyle),
              ),
            ],
          ),
          Divider(
            thickness: .5,
            color: context.colors.borderColor,
          ),
          Text(
            message,
            style: TextStyle(
              color: context.colors.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
          Divider(
            thickness: .5,
            color: context.colors.borderColor,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  'Total Final Score',
                  style: context.summaryStyle,
                ),
              ),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
              Expanded(
                child: Text(
                  'N/A',
                  style: context.summaryStyle,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Table extends StatelessWidget {
  const _Table({
    required this.miScores,
    required this.totalScore,
    required this.threshold,
  });

  final List<CostingMiScoreEntity> miScores;
  final String totalScore;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final color = MapColorUtil.instance.mapColor(totalScore, threshold);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(
                flex: 2,
                child: _HeaderCell(text: 'Name', textAlign: TextAlign.start),
              ),
              Expanded(child: _HeaderCell(text: 'Weight')),
              Expanded(child: _HeaderCell(text: 'Score')),
              Expanded(child: _HeaderCell(text: 'Final Score')),
            ],
          ),
          Divider(
            thickness: .5,
            color: context.colors.borderColor,
          ),
          ListView.separated(
            itemBuilder: (context, index) => _ContentRow(
              miScore: miScores[index],
              threshold: threshold,
            ),
            separatorBuilder: (context, index) => Divider(
              height: 1,
              thickness: .5,
              color: context.colors.borderColor,
            ),
            itemCount: miScores.length,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
          ),
          Divider(
            thickness: .5,
            color: context.colors.borderColor,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  'Total Final Score',
                  style: context.summaryStyle,
                ),
              ),
              const Expanded(child: SizedBox()),
              const Expanded(child: SizedBox()),
              Expanded(
                child: Text(
                  totalScore,
                  style: context.summaryStyle.copyWith(color: color),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell({
    required this.text,
    this.textAlign = TextAlign.center,
  });

  final String text;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Text(
        text,
        style: context.headerStyle,
        textAlign: textAlign,
      ),
    );
  }
}

class _ContentCell extends StatelessWidget {
  const _ContentCell({
    required this.text,
    this.textAlign = TextAlign.center,
    this.color,
  });

  final String text;
  final TextAlign textAlign;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Text(
        text,
        style: context.contentStyle.copyWith(color: color),
        textAlign: textAlign,
      ),
    );
  }
}

class _ContentRow extends StatelessWidget {
  const _ContentRow({
    required this.miScore,
    required this.threshold,
  });

  final CostingMiScoreEntity miScore;
  final ThresholdEntity threshold;

  @override
  Widget build(BuildContext context) {
    final color = MapColorUtil.instance.mapColor(miScore.score, threshold);

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: _ContentCell(
            text: miScore.indexName,
            textAlign: TextAlign.start,
          ),
        ),
        Expanded(
          child: _ContentCell(text: '${miScore.weight.removePercentToDouble}'),
        ),
        Expanded(child: _ContentCell(text: miScore.score, color: color)),
        Expanded(child: _ContentCell(text: miScore.finalScore)),
      ],
    );
  }
}

extension on BuildContext {
  TextStyle get headerStyle => TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: colors.blackKMK,
      );
  TextStyle get contentStyle => TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: colors.blackKMK,
      );
  TextStyle get summaryStyle => TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: colors.blackKMK,
      );
}
