// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:kmk/common/widgets/custom_form_field_widget.dart';
// import 'package:kmk/core/configs/theme/app_colors.dart';
// import 'package:kmk/features/auth/presentation/bloc/auth_bloc.dart';

// class PasswordFieldWidget extends StatelessWidget {
//   final TextEditingController passwordController;

//   const PasswordFieldWidget({super.key, required this.passwordController});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 14),
//       child: BlocBuilder<AuthBloc, AuthState>(
//         builder: (context, state) {
//           return CustomFormFieldWidget(
//             controller: passwordController,
//             title: 'Password',
//             hintText: 'Enter your password',
//             obscureText: state is ButtonShowPasswordState ? state.value : false,
//             suffixIcon: IconButton(
//               onPressed: () {
//                 context.read<AuthBloc>().add(
//                   ButtonShowPasswordOnChanged(value: true),
//                 );
//               },
//               icon: Icon(
//                 Icons.visibility_off,
//                 color: state is ButtonShowPasswordState
//                     ? state.value
//                           ? AppColors.blackColor
//                           : AppColors.enabledColor
//                     : AppColors.enabledColor,
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
