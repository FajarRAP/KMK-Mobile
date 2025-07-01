import 'package:flutter/material.dart';
import 'package:kmk/common/widgets/custom_form_field_widget.dart';

class UserIdFieldWidget extends StatelessWidget {
  final TextEditingController userIdController;

  const UserIdFieldWidget({super.key, required this.userIdController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: CustomFormFieldWidget(
        controller: userIdController,
        title: 'User ID',
        hintText: 'Enter your user ID',
      ),
    );
  }
}
