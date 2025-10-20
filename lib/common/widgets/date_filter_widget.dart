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
  const DateFilterWidget({
    super.key,
    this.onWeeklySubmit,
    this.onMonthlySelectionChanged,
    this.onCustomSubmit,
  });

  final void Function(PickerDateRange)? onWeeklySubmit;
  final void Function(PickerDateRange)? onMonthlySelectionChanged;
  final void Function(PickerDateRange)? onCustomSubmit;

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

  late DateFilterBloc _dateFilterBloc;

  DateTime? tempStart;
  DateTime? tempEnd;

  @override
  void initState() {
    super.initState();

    _dateFilterBloc = context.read<DateFilterBloc>();
  }

  @override
  void dispose() {
    _weeklyController.dispose();
    _monthlyController.dispose();
    _customController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.titleColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .07),
            blurRadius: 40,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          BlocBuilder<DateFilterBloc, DateFilterState>(
            builder: (context, state) {
              return Text(
                'Data displayed for ${state.startDate.toYmdFormat} - ${state.endDate.toYmdFormat}',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: context.colors.softGreyColor,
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
                  onTap: onWeeklyDateFilterTapped,
                  child: const _DateTimeRangePicker(title: 'Weekly'),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: onMonthlyDateFilterTapped,
                  child: const _DateTimeRangePicker(title: 'Monthly'),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: onCustomDateFilterTapped,
                  child: const _DateTimeRangePicker(title: 'Custom'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void onWeeklyDateFilterTapped() {
    showDialog(
      context: context,
      builder: (context) {
        _weeklyController.selectedDate = context
            .select((DateFilterBloc bloc) => bloc.state.selectedWeeklyDate);

        return Dialog(
          insetAnimationCurve: Curves.easeIn,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: SizedBox(
              height: 400.h,
              child: SfDateRangePicker(
                controller: _weeklyController,
                backgroundColor: context.colors.cardColor,
                selectionMode: DateRangePickerSelectionMode.single,
                todayHighlightColor: context.colors.resultTextColor,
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
                  textStyle: TextStyle(
                    fontSize: 12.sp,
                  ),
                  todayTextStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                  ),
                ),
                selectionShape: DateRangePickerSelectionShape.circle,
                selectionTextStyle: TextStyle(
                  color: context.colors.resultTextColor,
                  fontSize: 12.sp,
                ),
                selectionColor: AppColors.softGreyColor.withValues(alpha: 0.4),
                yearCellStyle: const DateRangePickerYearCellStyle(
                  todayCellDecoration: BoxDecoration(shape: BoxShape.rectangle),
                  textStyle: TextStyle(
                    color: Colors.black,
                  ),
                ),
                monthViewSettings: DateRangePickerMonthViewSettings(
                  showWeekNumber: true,
                  showTrailingAndLeadingDates: true,
                  weekNumberStyle: DateRangePickerWeekNumberStyle(
                    textStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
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
                onSelectionChanged: (dateRangePickerSelectionChangedArgs) {
                  _monthlyController.selectedDate = null;
                  _customController.selectedRange = null;

                  _dateFilterBloc.add(ChangeFilterDateEvent(
                    selectedWeeklyDate: _weeklyController.selectedDate,
                    selectedMonthlyDate: null,
                    selectedCustomRange: null,
                  ));

                  final selectedDate =
                      dateRangePickerSelectionChangedArgs.value as DateTime;

                  final adjustedstartDate = selectedDate
                      .subtract(Duration(days: selectedDate.weekday - 1));
                  final adjustedEndDate = selectedDate.add(
                    Duration(days: 7 - selectedDate.weekday),
                  );
                  final adjustedRange = PickerDateRange(
                    adjustedstartDate,
                    adjustedEndDate,
                  );

                  widget.onWeeklySubmit?.call(adjustedRange);

                  context.pop();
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
        _monthlyController.selectedDate = context
            .select((DateFilterBloc bloc) => bloc.state.selectedMonthlyDate);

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
                backgroundColor: context.colors.cardColor,
                selectionMode: DateRangePickerSelectionMode.single,
                selectionColor: AppColors.softGreyColor.withValues(alpha: 0.4),
                selectionRadius: 100.r,
                selectionShape: DateRangePickerSelectionShape.rectangle,
                selectionTextStyle: TextStyle(
                  color: context.colors.resultTextColor,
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
                yearCellStyle: DateRangePickerYearCellStyle(
                  todayTextStyle:
                      TextStyle(color: context.colors.resultTextColor),
                  todayCellDecoration: BoxDecoration(
                    border: Border.all(
                      width: 1.w,
                      color: AppColors.primaryPurple,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  textStyle: TextStyle(
                    color: context.colors.resultTextColor,
                    fontSize: 14.sp,
                  ),
                ),
                onSelectionChanged: (args) {
                  _weeklyController.selectedDate = null;
                  _customController.selectedRange = null;

                  _dateFilterBloc.add(ChangeFilterDateEvent(
                    selectedWeeklyDate: null,
                    selectedMonthlyDate: _monthlyController.selectedDate,
                    selectedCustomRange: null,
                  ));

                  if (args.value is DateTime) {
                    final selectedDate = args.value as DateTime;

                    _monthlyController.selectedDate = selectedDate;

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
        _customController.selectedRange = context
            .select((DateFilterBloc bloc) => bloc.state.selectedCustomRange);

        return Dialog(
          insetAnimationCurve: Curves.easeIn,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: SizedBox(
              height: 400.h,
              child: SfDateRangePicker(
                controller: _customController,
                backgroundColor: context.colors.cardColor,
                selectionMode: DateRangePickerSelectionMode.extendableRange,
                selectionColor: AppColors.primaryPurple,
                selectionTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                ),
                startRangeSelectionColor: AppColors.primaryPurple,
                endRangeSelectionColor: AppColors.primaryPurple,
                rangeSelectionColor:
                    AppColors.softGreyColor.withValues(alpha: 0.4),
                // showActionButtons: true,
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
                  textStyle: TextStyle(
                    fontSize: 12.sp,
                    color: context.colors.resultTextColor,
                  ),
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
                todayHighlightColor: context.colors.resultTextColor,
                yearCellStyle: const DateRangePickerYearCellStyle(
                  todayCellDecoration: BoxDecoration(shape: BoxShape.rectangle),
                  textStyle: TextStyle(color: Colors.black),
                ),
                onSelectionChanged: (args) {
                  if (args.value is PickerDateRange) {
                    final range = args.value as PickerDateRange;
                    final start = range.startDate;
                    final end = range.endDate;

                    if (start != null && end != null) {
                      _weeklyController.selectedDate = null;
                      _monthlyController.selectedDate = null;

                      _dateFilterBloc.add(ChangeFilterDateEvent(
                        selectedWeeklyDate: null,
                        selectedMonthlyDate: null,
                        selectedCustomRange: _customController.selectedRange,
                      ));

                      widget.onCustomSubmit?.call(range);

                      context.pop();
                    }
                  }
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DateTimeRangePicker extends StatelessWidget {
  const _DateTimeRangePicker({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.dateFilterBorderColor),
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            offset: const Offset(2, 2),
            blurRadius: 5,
          ),
        ],
        color: context.colors.dateFilterBackgroundColor,
      ),
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.colors.dateFilterForegroundColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
          SvgPicture.asset(
            AppVectors.calendarIcon,
            colorFilter: ColorFilter.mode(
              context.colors.dateFilterForegroundColor,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }
}
