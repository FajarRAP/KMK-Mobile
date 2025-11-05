import 'package:flutter/material.dart';

import '../../core/configs/theme/app_colors.dart';
import '../../core/shared/shared_methods.dart';

class CustomFormFieldWidget extends StatelessWidget {
  final double? width;
  final double? height;
  final String title;
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const CustomFormFieldWidget({
    super.key,
    this.width,
    this.height,
    required this.title,
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.suffixIcon,
    this.onChanged,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: context.colors.resultTextColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            obscureText: obscureText,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.enabledColor),
                borderRadius: BorderRadius.circular(4),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.focusedColor,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.redKMK, width: 2),
                borderRadius: BorderRadius.circular(4),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.redKMK, width: 2),
                borderRadius: BorderRadius.circular(4),
              ),
              suffixIcon: suffixIcon,
              hintText: hintText,
              hintStyle: const TextStyle(
                color: AppColors.hintTextColor,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                textBaseline: TextBaseline.alphabetic,
              ),
            ),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              textBaseline: TextBaseline.ideographic,
            ),
            cursorColor: AppColors.primaryPurple,
            onChanged: onChanged,
            validator: validator,
            keyboardType: keyboardType,
          ),
        ],
      ),
    );
  }
}
