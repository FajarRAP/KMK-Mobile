import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../core/configs/assets/app_vectors.dart';
import '../../core/configs/theme/app_colors.dart';
import '../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../core/shared/shared_methods.dart';

class DateFilterWidget extends StatefulWidget {
  final String startDate;
  final String endDate;
  final void Function(PickerDateRange)? onWeeklySubmit;
  final void Function(PickerDateRange)? onMonthlySelectionChanged;
  final void Function(PickerDateRange)? onCustomSubmit;

  const DateFilterWidget({
    super.key,
    required this.startDate,
    required this.endDate,
    this.onWeeklySubmit,
    this.onMonthlySelectionChanged,
    this.onCustomSubmit,
  });

  @override
  State<DateFilterWidget> createState() => _DateFilterWidgetState();
}

class _DateFilterWidgetState extends State<DateFilterWidget> {
  final DateRangePickerController _weeklyController =
      DateRangePickerController();
  final DateRangePickerController _monthlyController =
      DateRangePickerController();
  final DateRangePickerController _customController =
      DateRangePickerController();

  @override
  void dispose() {
    _weeklyController.dispose();
    _monthlyController.dispose();
    _customController.dispose();
    super.dispose();
  }

  void onWeeklyDateFilterTapped() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetAnimationCurve: Curves.easeIn,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: SizedBox(
              height: 400.h,
              child: SfDateRangePicker(
                controller: _weeklyController,
                backgroundColor: Colors.white,
                selectionMode: DateRangePickerSelectionMode.extendableRange,
                selectionTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                ),
                todayHighlightColor: AppColors.blackKMK,
                showActionButtons: true,
                showNavigationArrow: true,
                confirmText: 'SAVE',
                headerStyle: DateRangePickerHeaderStyle(
                  backgroundColor: AppColors.primaryPurple,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                monthCellStyle: DateRangePickerMonthCellStyle(
                  todayCellDecoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryPurple,
                  ),
                  textStyle: TextStyle(fontSize: 12.sp, color: Colors.black),
                  todayTextStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                selectionShape: DateRangePickerSelectionShape.circle,
                startRangeSelectionColor: AppColors.primaryPurple,
                endRangeSelectionColor: AppColors.primaryPurple,
                yearCellStyle: const DateRangePickerYearCellStyle(
                  todayCellDecoration: BoxDecoration(shape: BoxShape.rectangle),
                  textStyle: TextStyle(color: Colors.black),
                ),
                monthViewSettings: DateRangePickerMonthViewSettings(
                  showWeekNumber: true,
                  showTrailingAndLeadingDates: true,
                  weekNumberStyle: DateRangePickerWeekNumberStyle(
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                  viewHeaderStyle: DateRangePickerViewHeaderStyle(
                    backgroundColor: AppColors.primaryPurple,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  enableSwipeSelection: false,
                  firstDayOfWeek: 1,
                  dayFormat: 'EEE',
                ),
                onSelectionChanged: (args) {
                  int getWeekNumber(DateTime date) {
                    final firstDayOfYear = DateTime(date.year, 1, 1);
                    final daysDifference =
                        date.difference(firstDayOfYear).inDays;
                    return ((daysDifference + firstDayOfYear.weekday) / 7)
                        .ceil();
                  }

                  if (args.value is PickerDateRange) {
                    final PickerDateRange range = args.value;
                    final start = range.startDate;
                    final end = range.endDate ?? start;
                    final allowedWeekNumber = getWeekNumber(start!);
                    final startWeek = getWeekNumber(start);
                    final endWeek = getWeekNumber(end!);

                    if (startWeek != allowedWeekNumber ||
                        endWeek != allowedWeekNumber) {
                      _weeklyController.selectedRange = null;
                    }
                  }
                },
                onSubmit: (date) async {
                  _monthlyController.selectedDate = null;
                  _monthlyController.selectedRange = null;
                  _customController.selectedRange = null;

                  if (date is PickerDateRange) {
                    final startDate = date.startDate!;
                    final endDate = date.endDate ?? startDate;
                    final adjustedstartDate = startDate.subtract(
                      Duration(days: startDate.weekday - 1),
                    );
                    final adjustedEndDate = endDate.add(
                      Duration(days: 7 - endDate.weekday),
                    );
                    final adjustedRange = PickerDateRange(
                      adjustedstartDate,
                      adjustedEndDate,
                    );

                    _weeklyController.selectedRange = adjustedRange;

                    widget.onWeeklySubmit?.call(adjustedRange);
                  }
                  context.pop(context);
                },
                onCancel: () {
                  _weeklyController.selectedRange = null;
                  context.pop(context);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  void onMonthlyDateFilterTapped() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetAnimationCurve: Curves.easeIn,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: SizedBox(
              height: 300.h,
              child: SfDateRangePicker(
                controller: _monthlyController,
                view: DateRangePickerView.year,
                allowViewNavigation: false,
                backgroundColor: Colors.white,
                selectionMode: DateRangePickerSelectionMode.single,
                selectionColor: AppColors.greyShadow3Color.withValues(
                  alpha: 0.4,
                ),
                selectionRadius: 100.r,
                selectionShape: DateRangePickerSelectionShape.rectangle,
                selectionTextStyle: TextStyle(
                  color: Colors.black,
                  fontSize: 14.sp,
                ),
                showNavigationArrow: true,
                headerStyle: DateRangePickerHeaderStyle(
                  textAlign: TextAlign.center,
                  backgroundColor: AppColors.primaryPurple,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                todayHighlightColor: Colors.black,
                yearCellStyle: DateRangePickerYearCellStyle(
                  todayTextStyle: const TextStyle(color: Colors.black),
                  todayCellDecoration: BoxDecoration(
                    border: Border.all(
                      width: 1.w,
                      color: AppColors.primaryPurple,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  textStyle: TextStyle(color: Colors.black, fontSize: 14.sp),
                ),
                onSelectionChanged: (args) {
                  _weeklyController.selectedRange = null;
                  _customController.selectedRange = null;

                  if (args.value is DateTime) {
                    final selectedDate = args.value as DateTime;
                    final firstDayOfMonth = DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      1,
                    );
                    final lastDayOfMonth = DateTime(
                      selectedDate.year,
                      selectedDate.month + 1,
                      1,
                    ).subtract(const Duration(days: 1));

                    final adjustedRange = PickerDateRange(
                      firstDayOfMonth,
                      lastDayOfMonth,
                    );

                    widget.onMonthlySelectionChanged?.call(adjustedRange);

                    context.pop();
                  }
                },
              ),
            ),
          ),
        );
      },
    );
  }

  void onCustomDateFilterTapped() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetAnimationCurve: Curves.easeIn,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: SizedBox(
              height: 400.h,
              child: SfDateRangePicker(
                controller: _customController,
                backgroundColor: Colors.white,
                selectionMode: DateRangePickerSelectionMode.extendableRange,
                selectionColor: AppColors.primaryPurple,
                selectionTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                ),
                startRangeSelectionColor: AppColors.primaryPurple,
                endRangeSelectionColor: AppColors.primaryPurple,
                rangeSelectionColor: AppColors.greyShadow3Color.withValues(
                  alpha: 0.4,
                ),
                showActionButtons: true,
                selectionShape: DateRangePickerSelectionShape.circle,
                showNavigationArrow: true,
                headerStyle: DateRangePickerHeaderStyle(
                  backgroundColor: AppColors.primaryPurple,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                monthCellStyle: DateRangePickerMonthCellStyle(
                  todayCellDecoration: const BoxDecoration(
                    color: AppColors.primaryPurple,
                    shape: BoxShape.circle,
                  ),
                  textStyle: TextStyle(fontSize: 12.sp, color: Colors.black),
                  todayTextStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                rangeTextStyle: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
                monthViewSettings: DateRangePickerMonthViewSettings(
                  showTrailingAndLeadingDates: true,
                  weekNumberStyle: DateRangePickerWeekNumberStyle(
                    backgroundColor: AppColors.greyBorderColor,
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  viewHeaderStyle: DateRangePickerViewHeaderStyle(
                    backgroundColor: AppColors.primaryPurple,
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  firstDayOfWeek: 1,
                  dayFormat: 'EEE',
                ),
                confirmText: 'SAVE',
                todayHighlightColor: Colors.black,
                yearCellStyle: const DateRangePickerYearCellStyle(
                  todayCellDecoration: BoxDecoration(shape: BoxShape.rectangle),
                  textStyle: TextStyle(color: Colors.black),
                ),
                onSubmit: (date) {
                  _weeklyController.selectedRange = null;
                  _monthlyController.selectedDate = null;
                  _monthlyController.selectedRange = null;

                  if (date is PickerDateRange) {
                    final startDate = date.startDate!;
                    final endDate = date.endDate ?? startDate;
                    final adjustedRange = PickerDateRange(startDate, endDate);

                    _customController.selectedRange = adjustedRange;

                    widget.onCustomSubmit?.call(adjustedRange);
                  }
                  context.pop(context);
                },
                onCancel: () {
                  _customController.selectedRange = null;
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 40,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          BlocBuilder<DateFilterBloc, DateFilterState>(
            builder: (context, state) {
              return Text(
                // 'Data displayed for ${widget.startDate} - ${widget.endDate}',
                'Data displayed for ${state.startDate?.toYmdFormat} - ${state.endDate?.toYmdFormat}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.softGreyColor,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -0.02,
                ),
              );
            },
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onWeeklyDateFilterTapped(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.datePickerBackgroundColor,
                      border: Border.all(color: AppColors.softGreyColor),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          offset: const Offset(2, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Weekly',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SvgPicture.asset(AppVectors.calendarIcon),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onMonthlyDateFilterTapped(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.datePickerBackgroundColor,
                      border: Border.all(color: AppColors.softGreyColor),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          offset: const Offset(2, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Monthly',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SvgPicture.asset(AppVectors.calendarIcon),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => onCustomDateFilterTapped(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.datePickerBackgroundColor,
                      border: Border.all(color: AppColors.softGreyColor),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          offset: const Offset(2, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Custom',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SvgPicture.asset(AppVectors.calendarIcon),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
