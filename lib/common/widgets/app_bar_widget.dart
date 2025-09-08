import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../core/configs/theme/app_colors.dart';
import '../bloc/theme_mode_switch_cubit.dart';
import 'date_filter_widget.dart';

class AppBarWidget extends StatefulWidget {
  final String title;
  final double? fontSize;
  final bool hasSwitch;
  final bool hasBackButton;
  final VoidCallback? onBackButtonPressed;
  final String startDate;
  final String endDate;
  final void Function(PickerDateRange)? onWeeklySubmit;
  final void Function(PickerDateRange)? onMonthlySelectionChanged;
  final void Function(PickerDateRange)? onCustomSubmit;

  const AppBarWidget({
    super.key,
    required this.title,
    this.fontSize,
    this.hasSwitch = true,
    this.hasBackButton = false,
    this.onBackButtonPressed,
    this.startDate = '',
    this.endDate = '',
    this.onWeeklySubmit,
    this.onMonthlySelectionChanged,
    this.onCustomSubmit,
  });

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  void onSwitchChanged(bool value) {
    context.read<ThemeModeSwitchCubit>().changeSwitchValue(value);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        widget.title,
        style: TextStyle(fontSize: widget.fontSize ?? 20.sp),
      ),
      backgroundColor: Colors.black,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryPurple, AppColors.primaryBlue],
          ),
        ),
      ),
      actions: widget.hasSwitch
          ? [
              BlocBuilder<ThemeModeSwitchCubit, bool>(
                builder: (context, value) {
                  return Switch(
                    value: value,
                    onChanged: (value) => onSwitchChanged(value),
                    thumbIcon: const WidgetStateProperty<Icon>.fromMap(
                      <WidgetStatesConstraint, Icon>{
                        WidgetState.selected: Icon(
                          Icons.light_mode,
                          color: Colors.white,
                        ),
                        WidgetState.any: Icon(
                          Icons.dark_mode,
                          color: Colors.white,
                        ),
                      },
                    ),
                    activeTrackColor: AppColors.activeTrackColor,
                    activeColor: AppColors.activeThumbColor,
                    inactiveTrackColor: AppColors.inActiveTrackColor,
                    inactiveThumbColor: AppColors.inActiveThumbColor,
                    trackOutlineColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                  );
                },
              ),
            ]
          : null,
      bottom: PreferredSize(
        preferredSize: Size.zero,
        child: DateFilterWidget(
          startDate: widget.startDate,
          endDate: widget.endDate,
          onWeeklySubmit: widget.onWeeklySubmit,
          onMonthlySelectionChanged: widget.onMonthlySelectionChanged,
          onCustomSubmit: widget.onCustomSubmit,
        ),
      ),
      leading: widget.hasBackButton
          ? IconButton(
              onPressed: widget.onBackButtonPressed,
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 20,
              ),
            )
          : null,
    );
  }
}
