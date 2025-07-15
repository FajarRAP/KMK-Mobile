import 'package:flutter/material.dart';

class ProgressStatusWidget extends StatelessWidget {
  final double? width;
  final double? height;
  final String title;
  final TextStyle titleStyle;
  final Color backgroundColor;

  const ProgressStatusWidget({
    super.key,
    this.width,
    this.height,
    required this.title,
    required this.titleStyle,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Center(child: Text(title, style: titleStyle)),
      ),
    );
  }
}
