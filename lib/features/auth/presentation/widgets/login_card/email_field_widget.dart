import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/custom_form_field_widget.dart';

class EmailFieldWidget extends StatelessWidget {
  final TextEditingController emailController;

  const EmailFieldWidget({super.key, required this.emailController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: CustomFormFieldWidget(
        controller: emailController,
        title: 'User ID',
        hintText: 'Enter your email',
      ),
    );
  }
}
