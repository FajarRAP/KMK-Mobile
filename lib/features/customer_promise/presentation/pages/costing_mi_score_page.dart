import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../core/configs/constants/constants.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
import '../../../../core/error/failure.dart';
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
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          }

          if (state is FetchCostingMiScoreSuccess) {
            final costingMiScores = state.costingMiScores;
            final threshold = state.threshold;
            final finalScores = costingMiScores
                .map((costingMiScore) => costingMiScore.finalScore.toDouble);
            final totalScore = finalScores
                .fold(0.0, (sum, item) => sum + item)
                .toStringAsFixed(0);
            final color = state.thresholds.isNotEmpty
                ? MapColorUtil.instance.mapColor(totalScore, threshold)
                : context.colors.greyKMK;

            return RefreshIndicator(
              onRefresh: () async =>
                  _customerPromiseBloc.add(_fetchCostingMiScoreEvent.copyWith(
                startDate: _dateFilterBloc.startDate,
                endDate: _dateFilterBloc.endDate,
              )),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.colors.cardSurface,
                        border: Border.all(
                          color: context.colors.borderColor,
                          width: 0.7,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: cardBoxShadow,
                      ),
                      margin: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 20.h,
                      ),
                      child: Column(
                        children: [
                          BucketHeader(
                            bucketColor: color,
                            title: 'Costing (${costingMiScores.first.month})',
                          ),
                          _buildTable(
                            costingMiScores,
                            threshold,
                            color,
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
                slivers: [
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                        color: context.colors.cardSurface,
                        border: Border.all(
                          color: context.colors.borderColor,
                          width: 0.7,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: cardBoxShadow,
                      ),
                      margin: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 20.h,
                      ),
                      child: Column(
                        children: [
                          const BucketHeader(title: 'Costing'),
                          _buildEmptyTable(),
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

  Widget _buildEmptyTable() {
    return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 0.5,
                    color: context.colors.borderColor,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: _buildTableCell(
                      text: 'Name',
                      textAlign: TextAlign.start,
                      color: Colors.black,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _buildTableCell(
                      text: 'Weight',
                      textAlign: TextAlign.center,
                      color: Colors.black,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _buildTableCell(
                      text: 'Score',
                      textAlign: TextAlign.center,
                      color: Colors.black,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _buildTableCell(
                      text: 'Final Score',
                      textAlign: TextAlign.center,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 0.5,
                    color: context.colors.borderColor,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'Data Not Found',
                  style: TextStyle(
                    color: context.colors.onSurface,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  flex: 7,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      'Total Final Score',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: context.colors.blackKMK,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      'N/A',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: context.colors.greyKMK,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ));
  }

  Widget _buildTable(
    List<CostingMiScoreEntity> costingMiScores,
    ThresholdEntity threshold,
    Color color,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        children: [
          Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(),
              2: FlexColumnWidth(),
              3: FlexColumnWidth(),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5.h,
                      color: context.colors.borderColor,
                    ),
                  ),
                ),
                children: [
                  _buildTableCell(
                    text: 'Name',
                    textAlign: TextAlign.start,
                    color: Colors.black,
                  ),
                  _buildTableCell(
                    text: 'Weight',
                    textAlign: TextAlign.center,
                    color: Colors.black,
                  ),
                  _buildTableCell(
                    text: 'Score',
                    textAlign: TextAlign.center,
                    color: Colors.black,
                  ),
                  _buildTableCell(
                    text: 'Final Score',
                    textAlign: TextAlign.center,
                    color: Colors.black,
                  ),
                ],
              ),
              ...List.generate(costingMiScores.length, (index) {
                final color = MapColorUtil.instance
                    .mapColor(costingMiScores[index].score, threshold);

                return TableRow(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 0.5.h,
                        color: context.colors.borderColor,
                      ),
                    ),
                  ),
                  children: [
                    _buildTableCell(
                      isHeading: false,
                      text: costingMiScores[index].indexName,
                      textAlign: TextAlign.start,
                      color: color,
                    ),
                    _buildTableCell(
                      isHeading: false,
                      text: costingMiScores[index].weight.replaceAll('%', ''),
                      textAlign: TextAlign.center,
                      color: color,
                    ),
                    _buildTableCell(
                      isHeading: false,
                      isScore: true,
                      text: costingMiScores[index].score,
                      color: color,
                      textAlign: TextAlign.center,
                    ),
                    _buildTableCell(
                      isHeading: false,
                      text: costingMiScores[index].finalScore,
                      color: color,
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              }),
              TableRow(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Text(
                      'Total Final Score',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: context.colors.blackKMK,
                      ),
                    ),
                  ),
                  const SizedBox.shrink(),
                  const SizedBox.shrink(),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Text(
                      costingMiScores
                          .map((e) => double.tryParse(e.finalScore) ?? 0)
                          .fold(0.0, (sum, item) => sum + item)
                          .toStringAsFixed(0),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableCell({
    bool isHeading = true,
    bool isScore = false,
    required Color color,
    required TextAlign textAlign,
    required String text,
  }) {
    return TableCell(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: isHeading ? FontWeight.w500 : FontWeight.w400,
            color: isScore ? color : context.colors.blackKMK,
          ),
          textAlign: textAlign,
        ),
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
