import 'package:flutter/material.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';

class CustomAppbarWidget extends StatelessWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;

  const CustomAppbarWidget({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: Colors.black,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryPurple, AppColors.primaryBlue],
          ),
        ),
      ),
      actions: actions,
      leading: leading,
      bottom: bottom,
    );
  }
}
