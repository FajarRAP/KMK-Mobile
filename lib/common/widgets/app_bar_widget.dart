import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../core/configs/theme/app_colors.dart';
import '../../core/shared/shared_methods.dart';
import 'date_filter_widget.dart';
import 'toggle_dark_mode.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
    required this.title,
    this.hasSwitch = false,
    this.hasBackButton = true,
    this.onBackButtonPressed,
    this.onWeeklySubmit,
    this.onMonthlySelectionChanged,
    this.onCustomSubmit,
    this.fontSize,
  });

  final String title;
  final double? fontSize;
  final bool hasSwitch;
  final bool hasBackButton;
  final VoidCallback? onBackButtonPressed;
  final void Function(PickerDateRange)? onWeeklySubmit;
  final void Function(PickerDateRange)? onMonthlySelectionChanged;
  final void Function(PickerDateRange)? onCustomSubmit;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: TextStyle(fontSize: fontSize ?? 20),
      ),
      flexibleSpace: context.isDarkMode
          ? Container(
              decoration: BoxDecoration(
                color: context.colors.cardColor,
              ),
            )
          : Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryPurple,
                    AppColors.primaryBlue,
                  ],
                ),
              ),
            ),
      actions: hasSwitch ? [const ToggleDarkMode()] : null,
      bottom: PreferredSize(
        preferredSize: Size.zero,
        child: DateFilterWidget(
          onWeeklySubmit: onWeeklySubmit,
          onMonthlySelectionChanged: onMonthlySelectionChanged,
          onCustomSubmit: onCustomSubmit,
        ),
      ),
      leading: hasBackButton
          ? IconButton(
              onPressed: onBackButtonPressed,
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
