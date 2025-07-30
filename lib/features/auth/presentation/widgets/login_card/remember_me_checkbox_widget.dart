// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:kmk/core/configs/theme/app_colors.dart';
// import 'package:kmk/features/auth/presentation/bloc/auth_bloc.dart';

// class RememberMeCheckboxWidget extends StatelessWidget {
//   const RememberMeCheckboxWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 5),
//       child: BlocBuilder<AuthBloc, AuthState>(
//         builder: (context, state) {
//           return CheckboxListTile(
//             value: state is CheckboxRememberMeState ? state.value : false,
//             onChanged: (value) {
//               context.read<AuthBloc>().add(
//                 CheckboxRememberMeOnChanged(value: value!),
//               );
//             },
//             title: const Text(
//               'Remember me',
//               style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
//             ),
//             controlAffinity: ListTileControlAffinity.leading,
//             side: const BorderSide(
//               color: AppColors.enabledCheckboxColor,
//               width: 2.2,
//             ),
//             activeColor: AppColors.focusedColor,
//             splashRadius: 0,
//             dense: true,
//             visualDensity: VisualDensity.compact,
//             contentPadding: EdgeInsets.zero,
//           );
//         },
//       ),
//     );
//   }
// }
