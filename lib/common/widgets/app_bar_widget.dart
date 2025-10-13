import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../core/configs/theme/app_theme.dart';
import '../../core/presentation/blocs/theme/theme_bloc.dart';
import '../../core/shared/shared_methods.dart';
import 'date_filter_widget.dart';
import 'toggle_dark_mode.dart';

class AppBarWidget extends StatelessWidget {
  final String title;
  final double? fontSize;
  final bool hasSwitch;
  final bool hasBackButton;
  final VoidCallback? onBackButtonPressed;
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
    this.onWeeklySubmit,
    this.onMonthlySelectionChanged,
    this.onCustomSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeData>(
      builder: (context, theme) {
        return AppBar(
          title: Text(
            title,
            style: TextStyle(
              color: context.colors.headerTitleColor,
              fontSize: fontSize ?? 20.sp,
            ),
          ),
          backgroundColor: Colors.black,
          flexibleSpace: Container(
            decoration: theme == AppTheme.lightTheme
                ? BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        context.colors.primaryPurple,
                        context.colors.primaryBlue
                      ],
                    ),
                  )
                : BoxDecoration(
                    color: context.colors.headerColor,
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
      },
    );
  }
}
