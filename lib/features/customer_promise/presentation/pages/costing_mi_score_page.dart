import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../../common/widgets/app_bar_widget.dart';
import '../../../../../common/widgets/footer_widget.dart';
import '../../../../../core/configs/theme/app_colors.dart';
import '../../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../../core/shared/shared_methods.dart';
import '../../../../common/utils/map_color_util.dart';
import '../../../../core/domain/entities/threshold_entity.dart';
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
          } else if (state is FetchCostingMiScoreSuccess) {
            final costingMiScores = state.costingMiScores;
            final threshold = state.threshold;

            final totalScore = costingMiScores
                .map((costingMiScore) =>
                    double.tryParse(costingMiScore.finalScore) ?? 0.0)
                .fold(0.0, (sum, item) => sum + item)
                .toStringAsFixed(0);
            final color = MapColorUtil.mapColor(
              context,
              totalScore,
              threshold,
            );

            return LayoutBuilder(
              builder: (context, constraints) {
                return RefreshIndicator(
                  onRefresh: () async => _customerPromiseBloc
                      .add(_fetchCostingMiScoreEvent.copyWith(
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
                              width: 520.w,
                              margin: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 20.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: AppColors.borderColor,
                                  width: 0.7,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.2,
                                    ),
                                    blurRadius: 15.r,
                                  ),
                                  BoxShadow(
                                    color: Colors.black.withValues(
                                      alpha: 0.05,
                                    ),
                                    blurRadius: 10.r,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 35,
                                    padding: const EdgeInsets.only(
                                      left: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: MapColorUtil.mapColor(
                                        context,
                                        totalScore,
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
                                        'Costing (${costingMiScores.first.month})',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  _buildTable(
                                    costingMiScores,
                                    threshold,
                                    color,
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
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }

  Padding _buildTable(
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
                      color: AppColors.borderColor,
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
                final color = MapColorUtil.mapColor(
                  context,
                  costingMiScores[index].score,
                  threshold,
                );

                return TableRow(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 0.5.h,
                        color: AppColors.borderColor,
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
                        color: AppColors.blackKMK,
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

  TableCell _buildTableCell({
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
            color: isScore ? color : AppColors.blackKMK,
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

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _customerPromiseBloc.add(_fetchCostingMiScoreEvent.copyWith(
      startDate: range.startDate,
      endDate: range.endDate,
    ));
  }
}
