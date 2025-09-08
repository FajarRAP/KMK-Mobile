// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';

// import '../../../../../common/widgets/custom_filled_button_widget.dart';
// import '../../../../../core/params/params.dart';
// import '../../bloc/auth_bloc.dart';

// class LoginButtonWidget extends StatelessWidget {
//   final TextEditingController userIdController;
//   final TextEditingController passwordController;
//   final bool rememberMe;

//   const LoginButtonWidget({
//     super.key,
//     required this.userIdController,
//     required this.passwordController,
//     required this.rememberMe,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 14),
//       child: BlocConsumer<AuthBloc, AuthState>(
//         listener: (context, state) {
//           if (state is LoginValidationSuccess) {
//             context.goNamed('main');
//           }
//         },
//         builder: (context, state) {
//           return CustomFilledButtonWidget(
//             enabled: state is LoginButtonEnabled ? true : false,
//             title: 'Login',
//             isLoading: state is LoginLoading ? true : false,
//             onTap: () {
//               context.read<AuthBloc>().add(
//                 ValidateFelds(
//                   userId: userIdController.text,
//                   password: passwordController.text,
//                 ),
//               );
//               if (state is LoginValidationSuccess) {
//                 context.read<AuthBloc>().add(
//                   Login(
//                     loginParams: LoginParams(
//                       uId: userIdController.text,
//                       password: passwordController.text,
//                       rememberMe: rememberMe,
//                     ),
//                   ),
//                 );
//               } else {}
//             },
//           );
//         },
//       ),
//     );
//   }
// }
