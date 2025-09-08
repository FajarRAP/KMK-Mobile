import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kmk/common/widgets/app_bar_widget.dart';
import 'package:kmk/common/widgets/footer_widget.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/core/di/injections.dart';
import 'package:kmk/core/shared/shared_methods.dart';
import 'package:kmk/features/customer_promise/costing_mi_score/domain/entities/costing_mi_score_entity.dart';
import 'package:kmk/features/customer_promise/costing_mi_score/presentation/bloc/costing_mi_score_bloc.dart';

class CostingMiScorePage extends StatelessWidget {
  final String startDate;
  final String endDate;

  final categories = [
    {'type': 'Labor Mins Improvement', 'rate': '92%', 'color': 'yellow'},
    {'type': 'DN/CN AMT', 'rate': '74%', 'color': 'red'},
    {'type': 'Quote Timeliness (Pre Conf)', 'rate': '92%', 'color': 'yellow'},
    {'type': 'Modernization Value Capture', 'rate': '86%', 'color': 'red'},
    {'type': 'CBD Accuracy Audit', 'rate': '79%', 'color': 'red'},
    {'type': 'Rework Reduction', 'rate': '68%', 'color': 'red'},
    {'type': 'BOL Placeholder Comments', 'rate': '91%', 'color': 'yellow'},
    {'type': 'Weighted Submission Quality', 'rate': '92%', 'color': 'yellow'},
  ];

  CostingMiScorePage({
    super.key,
    required this.startDate,
    required this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: AppBarWidget(
          title: 'Costing MI Score',
          hasSwitch: false,
          hasBackButton: true,
          startDate: startDate,
          endDate: endDate,
          onBackButtonPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocProvider(
        create: (context) =>
            injection<CostingMiScoreBloc>()
              ..add(GetDataMiScore(startDate: startDate, endDate: endDate)),
        child: BlocConsumer<CostingMiScoreBloc, CostingMiScoreState>(
          listener: (context, state) {
            if (state is CostingMiScoreFailure) {
              log('error message: ${state.message}');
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
              final data = state.data;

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
                            // Container(
                            //   margin: EdgeInsets.symmetric(
                            //     horizontal: 10.w,
                            //     vertical: 20.h,
                            //   ),
                            //   padding: const EdgeInsets.only(bottom: 10),
                            //   decoration: BoxDecoration(
                            //     color: Colors.white,
                            //     border: Border.all(
                            //       color: AppColors.borderColor,
                            //       width: 0.7,
                            //     ),
                            //     borderRadius: BorderRadius.circular(10),
                            //     boxShadow: [
                            //       BoxShadow(
                            //         offset: const Offset(0, 4),
                            //         color: Colors.black.withValues(alpha: 0.07),
                            //         blurRadius: 50,
                            //       ),
                            //     ],
                            //   ),
                            //   child: Column(
                            //     children: [
                            //       Container(
                            //         height: 35,
                            //         padding: const EdgeInsets.only(left: 12),
                            //         decoration: const BoxDecoration(
                            //           color: AppColors.redKMK,
                            //           borderRadius: BorderRadius.only(
                            //             topLeft: Radius.circular(8),
                            //             topRight: Radius.circular(8),
                            //           ),
                            //         ),
                            //         child: const Align(
                            //           alignment: Alignment.centerLeft,
                            //           child: Text(
                            //             'Costing',
                            //             style: TextStyle(
                            //               fontSize: 16,
                            //               color: Colors.white,
                            //               fontWeight: FontWeight.w600,
                            //             ),
                            //           ),
                            //         ),
                            //       ),
                            //       ...List.generate(categories.length, (index) {
                            //         final category = categories[index];
                            //         return CategoryItemWidget(
                            //           title: category['type']!,
                            //           rate: category['rate']!,
                            //           colorBucket: switch (category['color']) {
                            //             'yellow' => AppColors.yellowKMK,
                            //             'red' => AppColors.redKMK,
                            //             _ => AppColors.greyKMK,
                            //           },
                            //         );
                            //       }),
                            //     ],
                            //   ),
                            // ),
                            Scrollbar(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Container(
                                  width: 520.w,
                                  margin: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 20.h,
                                  ),
                                  // padding: const EdgeInsets.only(bottom: 10),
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
                                        decoration: const BoxDecoration(
                                          color: AppColors.greenKMK,
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(8),
                                            topRight: Radius.circular(8),
                                          ),
                                        ),
                                        child: const Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Costing',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                      _buildTable(data),
                                    ],
                                  ),
                                ),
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
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }

  Padding _buildTable(List<CostingMiScoreEntity> data) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        children: [
          Table(
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(3),
              2: FlexColumnWidth(),
              3: FlexColumnWidth(),
              4: FlexColumnWidth(),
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
                  _buildTableCell(text: 'Month', textAlign: TextAlign.start),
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
                      text: data[index].month,
                      textAlign: TextAlign.start,
                    ),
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
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Row(
              children: [
                Expanded(
                  flex: 10,
                  child: Text(
                    'Total Final Score',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.blackKMK,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    data
                        .map((e) => double.tryParse(e.finalScore) ?? 0)
                        .fold(0.0, (sum, item) => sum + item)
                        .toString(),
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.greenKMK,
                    ),
                  ),
                ),
              ],
            ),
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
