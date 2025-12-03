import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/configs/assets/app_images.dart';
import '../../../../core/configs/router/app_router.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../../../../core/presentation/blocs/date_filter/date_filter_bloc.dart';
import '../../../../core/presentation/blocs/theme/theme_bloc.dart';
import '../../../../core/presentation/widgets/loading_indicator.dart';
import '../../../../core/shared/shared_methods.dart';
import '../../domain/entities/user_entity.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/profile_picture.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: BlocBuilder<AuthBloc, AuthState>(
          bloc: authBloc..add(const GetUserEvent()),
          buildWhen: (previous, current) => current is GetUser,
          builder: (context, state) {
            if (state is GetUserLoading) {
              return const LoadingIndicator();
            }

            if (state is GetUserLoaded) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final screenHeight = constraints.maxHeight;

                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: screenHeight <= 640 ? 20 : 30,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: screenHeight * 0.9,
                          child: Stack(
                            children: [
                              BlocBuilder<ThemeBloc, ThemeMode>(
                                builder: (context, themeMode) {
                                  return Container(
                                    alignment: Alignment.center,
                                    height: 147.h,
                                    width: double.infinity,
                                    decoration: themeMode == ThemeMode.light
                                        ? BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                context.colors.primaryPurple,
                                                context.colors.primaryBlue,
                                              ],
                                            ),
                                          )
                                        : BoxDecoration(
                                            color: context.colors.headerColor,
                                          ),
                                    child: Text(
                                      'Profile',
                                      style: TextStyle(
                                        fontFamily: 'Plus Jakarta Sans',
                                        fontSize: 22.sp,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: -0.02,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Positioned(
                                left: 0,
                                top: 98.h,
                                right: 0,
                                child: _EmployeeProfile(state.user),
                              ),
                            ],
                          ),
                        ),
                        const Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                              child: SizedBox(
                                width: double.infinity,
                                child: _LogoutButton(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}

class _EmployeeProfile extends StatelessWidget {
  const _EmployeeProfile(this.user);

  final UserEntity? user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Profile pic
        CachedNetworkImage(
          imageUrl: user?.profilePicture ?? '',
          imageBuilder: (context, imageProvider) =>
              ProfilePicture(image: imageProvider),
          placeholder: (context, _) =>
              const ProfilePicture(image: AssetImage(AppImages.profileIcon)),
          errorWidget: (context, _, __) =>
              const ProfilePicture(image: AssetImage(AppImages.profileIcon)),
          fit: BoxFit.cover,
          fadeInDuration: const Duration(milliseconds: 300),
          fadeInCurve: Curves.easeIn,
        ),
        SizedBox(height: 10.h),
        // Name
        Text(
          user?.employeeName != '' ? user?.employeeName ?? '-' : '-',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: context.colors.resultTextColor,
          ),
        ),
        SizedBox(height: 10.h),
        // Position,
        Text(
          '${user?.departmentName != '' ? user?.departmentName ?? '-' : '-'} | ${(user?.departmentDetail != '' ? user?.departmentDetail ?? '-' : '-').toTitleCase}',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: context.colors.neutralKMKColor,
          ),
        ),
        SizedBox(height: 5.h),
        // Telephone number
        Text(
          user?.employeeNumber != '' ? user?.employeeNumber ?? '-' : '-',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: context.colors.navbarTitleColor,
          ),
        ),
        SizedBox(height: 30.h),
        // Card
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: context.colors.cardColor,
            borderRadius: BorderRadius.circular(5.r),
          ),
          child: Column(
            spacing: 10.h,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Organization ID:', style: TextStyle(fontSize: 14.sp)),
                  Text(
                    user?.organizationId != ''
                        ? user?.organizationId ?? '-'
                        : '-',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.resultTextColor,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Job Role:', style: TextStyle(fontSize: 14.sp)),
                  Text(
                    user?.jobName != '' ? user?.jobName ?? '-' : '-',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.resultTextColor,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Level:', style: TextStyle(fontSize: 14.sp)),
                  Text(
                    user?.levelName != '' ? user?.levelName ?? '-' : '-',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.resultTextColor,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Sex:', style: TextStyle(fontSize: 14.sp)),
                  Text(
                    (user?.sex != '' ? user?.sex ?? '-' : '-').toTitleCase,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: context.colors.resultTextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    final authBloc = context.read<AuthBloc>();

    return SizedBox(
      height: 44.h,
      child: BlocListener<AuthBloc, AuthState>(
        bloc: authBloc,
        listener: (context, state) {
          if (state is LogoutError) {
            dangerFlushbar(state.failure.message);
          }

          if (state is LogoutLoaded) {
            context.goNamed(loginRoute);
          }
        },
        child: FilledButton(
          onPressed: () {
            context.read<AuthBloc>().add(const LogoutEvent());
            context.read<DateFilterBloc>().add(ResetDateEvent());
            context.read<AuthBloc>().userAccess = null;
          },
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.r),
            ),
            backgroundColor: AppColors.primaryFutureBlueColor,
          ),
          child: Text(
            'Sign Out',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
