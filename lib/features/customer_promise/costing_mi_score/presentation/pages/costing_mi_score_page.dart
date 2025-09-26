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
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/costing_mi_score_entity.dart';
import '../bloc/costing_mi_score_bloc.dart';

class CostingMiScorePage extends StatefulWidget {
  const CostingMiScorePage({super.key});

  @override
  State<CostingMiScorePage> createState() => _CostingMiScorePageState();
}

class _CostingMiScorePageState extends State<CostingMiScorePage> {
  late final DateFilterBloc _dateFilterBloc;
  late final CostingMiScoreBloc _costingMiScoreBloc;
  late final String _startDate, _endDate;
  late final GetDataMiScoreEvent _getDataMiScoreEvent;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
    _costingMiScoreBloc = context.read<CostingMiScoreBloc>();

    _startDate = _dateFilterBloc.state.startDate!.toYmdFormat;
    _endDate = _dateFilterBloc.state.endDate!.toYmdFormat;

    _getDataMiScoreEvent = GetDataMiScoreEvent(
      organizationId: 'K1',
      startDate: _startDate,
      endDate: _endDate,
    );

    _costingMiScoreBloc..add(_getDataMiScoreEvent);
  }

  void _onRangePicked(PickerDateRange range) {
    if (range.startDate == null || range.endDate == null) {
      return;
    }

    _dateFilterBloc.add(ChangeDate(
      startDate: range.startDate!,
      endDate: range.endDate!,
    ));

    _costingMiScoreBloc..add(_getDataMiScoreEvent);
  }

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Costing MI Score',
          hasSwitch: false,
          hasBackButton: true,
          startDate: _startDate,
          endDate: _endDate,
          onWeeklySubmit: _onRangePicked,
          onMonthlySelectionChanged: _onRangePicked,
          onCustomSubmit: _onRangePicked,
          onBackButtonPressed: () => context.goNamed('dashboard'),
        ),
      ),
      body: BlocConsumer<CostingMiScoreBloc, CostingMiScoreState>(
        listener: (context, state) {
          if (state is CostingMiScoreFailure) {
            showCustomSnackbar(context, state.message);
          }
        },
        builder: (context, state) {
          if (state is CostingMiScoreLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryPurple,
              ),
            );
          } else if (state is CostingMiScoreSuccess) {
            final bucketColor = state.bucketColor;
            final data = state.data;

            return LayoutBuilder(
              builder: (context, constraints) {
                return RefreshIndicator(
                  color: AppColors.primaryPurple,
                  onRefresh: () async =>
                      _costingMiScoreBloc..add(_getDataMiScoreEvent),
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
                                      color: switch (bucketColor) {
                                        'red' => AppColors.redKMK,
                                        'yellow' => AppColors.yellowKMK,
                                        'green' => AppColors.greenKMK,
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
                                        'Costing (${data.first.month})',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                  _buildTable(bucketColor, data),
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

  Padding _buildTable(String bucketColor, List<CostingMiScoreEntity> data) {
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
                  _buildTableCell(text: 'Name', textAlign: TextAlign.start),
                  _buildTableCell(text: 'Weight', textAlign: TextAlign.center),
                  _buildTableCell(text: 'Score', textAlign: TextAlign.center),
                  _buildTableCell(
                    text: 'Final Score',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              ...List.generate(
                data.length,
                (index) => TableRow(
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
                      text: data[index].indexName,
                      textAlign: TextAlign.start,
                    ),
                    _buildTableCell(
                      isHeading: false,
                      text: data[index].weight.replaceAll('%', ''),
                      textAlign: TextAlign.center,
                    ),
                    _buildTableCell(
                      isHeading: false,
                      isScore: true,
                      text: data[index].score,
                      color: data[index].color!,
                      textAlign: TextAlign.center,
                    ),
                    _buildTableCell(
                      isHeading: false,
                      text: data[index].finalScore,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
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
                      data
                          .map((e) => double.tryParse(e.finalScore) ?? 0)
                          .fold(0.0, (sum, item) => sum + item)
                          .toStringAsFixed(0),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: switch (bucketColor) {
                          'red' => AppColors.redKMK,
                          'yellow' => AppColors.yellowKMK,
                          'green' => AppColors.greenKMK,
                          _ => AppColors.greyKMK,
                        },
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
    String color = '',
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
            color: isScore
                ? switch (color) {
                    'red' => AppColors.redKMK,
                    'yellow' => AppColors.yellowKMK,
                    'green' => AppColors.greenKMK,
                    _ => AppColors.greyKMK,
                  }
                : AppColors.blackKMK,
          ),
          textAlign: textAlign,
        ),
      ),
    );
  }
}
