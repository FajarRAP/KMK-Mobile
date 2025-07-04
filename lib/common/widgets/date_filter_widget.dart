import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class DateFilterWidget extends StatefulWidget {
  const DateFilterWidget({super.key});

  @override
  State<DateFilterWidget> createState() => _DateFilterWidgetState();
}

class _DateFilterWidgetState extends State<DateFilterWidget> {
  void onWeeklyDateFilterTapped() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetAnimationCurve: Curves.easeIn,
          insetPadding: const EdgeInsets.symmetric(
            vertical: 230,
            horizontal: 40,
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: SfDateRangePicker(
              backgroundColor: Colors.white,
              selectionMode: DateRangePickerSelectionMode.single,
              selectionColor: AppColors.primaryPurple,
              selectionRadius: 20,
              selectionTextStyle: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              onSelectionChanged: (dateRangePickerSelectionChangedArgs) {
                print('${dateRangePickerSelectionChangedArgs.value}');
              },
              showActionButtons: true,
              showNavigationArrow: true,
              headerStyle: const DateRangePickerHeaderStyle(
                backgroundColor: AppColors.primaryPurple,
                textStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              monthCellStyle: const DateRangePickerMonthCellStyle(
                todayCellDecoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.greyShadow3Color,
                ),
                textStyle: TextStyle(fontSize: 14, color: Colors.black),
                todayTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              monthViewSettings: const DateRangePickerMonthViewSettings(
                showWeekNumber: true,
                showTrailingAndLeadingDates: true,
                weekNumberStyle: DateRangePickerWeekNumberStyle(
                  backgroundColor: AppColors.greyBorderColor,
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                viewHeaderStyle: DateRangePickerViewHeaderStyle(
                  backgroundColor: AppColors.primaryPurple,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                firstDayOfWeek: 1,
                dayFormat: 'EEE',
              ),
              toggleDaySelection: true,
              confirmText: 'SELECT',
              todayHighlightColor: Colors.black,
              yearCellStyle: const DateRangePickerYearCellStyle(
                todayCellDecoration: BoxDecoration(shape: BoxShape.rectangle),
                textStyle: TextStyle(color: Colors.black),
              ),
              onSubmit: (p0) => print('submit'),
              onCancel: () => Navigator.pop(context),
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
          insetPadding: const EdgeInsets.symmetric(
            vertical: 250,
            horizontal: 40,
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: SfDateRangePicker(
              view: DateRangePickerView.year,
              allowViewNavigation: false,
              backgroundColor: Colors.white,
              selectionMode: DateRangePickerSelectionMode.single,
              selectionColor: AppColors.greyShadow3Color.withValues(alpha: 0.4),
              selectionRadius: 100,
              selectionShape: DateRangePickerSelectionShape.rectangle,
              selectionTextStyle: const TextStyle(
                color: Colors.black,
                fontSize: 14,
              ),
              onSelectionChanged: (dateRangePickerSelectionChangedArgs) {
                print('${dateRangePickerSelectionChangedArgs.value}');
              },
              showNavigationArrow: true,
              headerStyle: const DateRangePickerHeaderStyle(
                textAlign: TextAlign.center,
                backgroundColor: AppColors.primaryPurple,
                textStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              confirmText: 'SELECT',
              todayHighlightColor: Colors.black,
              yearCellStyle: DateRangePickerYearCellStyle(
                todayTextStyle: const TextStyle(color: Colors.black),
                todayCellDecoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: AppColors.greyShadow3Color,
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                textStyle: const TextStyle(color: Colors.black, fontSize: 14),
              ),
              onSubmit: (p0) => print('submit'),
              onCancel: () => Navigator.pop(context),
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
          insetPadding: const EdgeInsets.symmetric(
            vertical: 230,
            horizontal: 40,
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: SfDateRangePicker(
              backgroundColor: Colors.white,
              selectionMode: DateRangePickerSelectionMode.range,
              selectionColor: AppColors.primaryPurple,
              selectionTextStyle: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              startRangeSelectionColor: AppColors.primaryPurple,
              endRangeSelectionColor: AppColors.primaryPurple,
              rangeSelectionColor: AppColors.greyShadow3Color.withValues(
                alpha: 0.4,
              ),
              showActionButtons: true,
              selectionShape: DateRangePickerSelectionShape.rectangle,
              onSelectionChanged: (dateRangePickerSelectionChangedArgs) {
                print('${dateRangePickerSelectionChangedArgs.value}');
              },
              showNavigationArrow: true,
              headerStyle: const DateRangePickerHeaderStyle(
                backgroundColor: AppColors.primaryPurple,
                textStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              monthCellStyle: const DateRangePickerMonthCellStyle(
                todayCellDecoration: BoxDecoration(
                  color: AppColors.greyShadow3Color,
                  shape: BoxShape.circle,
                ),
                textStyle: TextStyle(fontSize: 14, color: Colors.black),
                todayTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              monthViewSettings: const DateRangePickerMonthViewSettings(
                showTrailingAndLeadingDates: true,
                weekNumberStyle: DateRangePickerWeekNumberStyle(
                  backgroundColor: AppColors.greyBorderColor,
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                viewHeaderStyle: DateRangePickerViewHeaderStyle(
                  backgroundColor: AppColors.primaryPurple,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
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
              onSubmit: (p0) => print('submit'),
              onCancel: () => Navigator.pop(context),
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
          const Text(
            'Data displayed for april 29, 2025 - April 29, 2025',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.softGreyColor,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.02,
            ),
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
