import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/utils/converter_util.dart';
import '../../../../core/configs/assets/app_images.dart';
import '../../../../core/configs/theme/app_colors.dart';
import '../bloc/profile_bloc.dart';
import '../widgets/profile_picture_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();

    final state = context.read<ProfileBloc>().state;
    if (state is! ProfileUserDataLoaded) {
      context.read<ProfileBloc>().add(ProfileGetUserData());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 30.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 500.h,
                          child: Stack(
                            children: [
                              Container(
                                height: 147.h,
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.primaryPurple,
                                      AppColors.primaryBlue,
                                    ],
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(bottom: 8.h),
                                  child: Center(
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
                                  ),
                                ),
                              ),
                              _buildEmployeeProfile(),
                            ],
                          ),
                        ),
                        const Spacer(),
                        _buildAppVersion(),
                        const SizedBox(height: 20),
                        _buildButtonSignOut(context),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );

    // Scaffold(
    //   body: SingleChildScrollView(
    //     child: Padding(
    //       padding: EdgeInsets.only(bottom: 30.h),
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.stretch,
    //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //         children: [
    //           SizedBox(
    //             height: 500.h,
    //             child: Stack(
    //               children: [
    //                 Container(
    //                   height: 147.h,
    //                   decoration: const BoxDecoration(
    //                     gradient: LinearGradient(
    //                       colors: [
    //                         AppColors.primaryPurple,
    //                         AppColors.primaryBlue,
    //                       ],
    //                     ),
    //                   ),
    //                   child: Padding(
    //                     padding: EdgeInsets.only(bottom: 8.h),
    //                     child: Center(
    //                       child: Text(
    //                         'Profile',
    //                         style: TextStyle(
    //                           fontFamily: 'Plus Jakarta Sans',
    //                           fontSize: 22.sp,
    //                           fontWeight: FontWeight.w800,
    //                           color: Colors.white,
    //                           letterSpacing: -0.02,
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //                 _buildEmployeeProfile(),
    //               ],
    //             ),
    //           ),
    //           // const Spacer(),
    //           // SizedBox(height: 30.h),
    //           _buildAppVersion(),
    //           SizedBox(height: 30.h),
    //           _buildButtonSignOut(context),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }

  Widget _buildEmployeeProfile() {
    return Positioned(
      left: 0,
      top: 98.h,
      right: 0,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileUserDataLoaded) {
            final userData = state.userData;
            log('pp: ${userData.profilePicture}');
            return Column(
              children: [
                // Profile pic,
                CachedNetworkImage(
                  imageUrl: userData.profilePicture!,
                  imageBuilder: (context, imageProvider) =>
                      ProfilePictureWidget(image: imageProvider),
                  placeholder: (context, _) => const ProfilePictureWidget(
                    image: AssetImage(AppImages.profileIcon),
                  ),
                  errorWidget: (context, _, _) => const ProfilePictureWidget(
                    image: AssetImage(AppImages.profileIcon),
                  ),
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 300),
                  fadeInCurve: Curves.easeIn,
                ),
                SizedBox(height: 10.h),
                // Name
                Text(
                  userData.empName ?? '',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10.h),
                // Position,
                Text(
                  '${userData.deptNm ?? ''} | ${ConverterUtil.toTitleCase(userData.deptDetail ?? '')}',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.neutralKMKColor,
                  ),
                ),
                SizedBox(height: 5.h),
                // Telephone number
                Text(
                  userData.empNo ?? '',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.blackKMK,
                  ),
                ),
                SizedBox(height: 30.h),
                // Card,
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                  child: Column(
                    spacing: 10.h,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Organization ID:',
                            style: TextStyle(fontSize: 14.sp),
                          ),
                          Text(
                            userData.orgId ?? '',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackKMK,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Employee Status:',
                            style: TextStyle(fontSize: 14.sp),
                          ),
                          Text(
                            'Active',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.greenKMK,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Sex:', style: TextStyle(fontSize: 14.sp)),
                          Text(
                            ConverterUtil.toTitleCase(userData.sex ?? ''),
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.blackKMK,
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
          return _buildEmployeeProfilePlaceholder();
        },
      ),
    );
  }

  Column _buildEmployeeProfilePlaceholder() {
    return Column(
      children: [
        // Profile pic
        const ProfilePictureWidget(image: AssetImage(AppImages.profileIcon)),
        SizedBox(height: 10.h),
        // Name
        Text(
          '',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 10.h),
        // Position,
        Text(
          '',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.neutralKMKColor,
          ),
        ),
        SizedBox(height: 5.h),
        // Telephone number
        Text(
          '',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w400,
            color: AppColors.blackKMK,
          ),
        ),
        SizedBox(height: 30.h),
        // Card,
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: Colors.white,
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
                    '',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackKMK,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Employee Status:', style: TextStyle(fontSize: 14.sp)),
                  Text(
                    '',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.greenKMK,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Sex:', style: TextStyle(fontSize: 14.sp)),
                  Text(
                    '',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.blackKMK,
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

  Widget _buildAppVersion() {
    return Text(
      'Version 1.0.1',
      style: TextStyle(fontSize: 12.sp, color: AppColors.softGreyColor),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildButtonSignOut(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: SizedBox(
        height: 44.h,
        child: BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileNavigateToLoginPage) {
              context.goNamed('login');
            }
          },
          child: FilledButton(
            onPressed: () {
              context.read<ProfileBloc>().add(ProfileLogoutUser());
            },
            style: ButtonStyle(
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
              ),
              backgroundColor: const WidgetStatePropertyAll(
                AppColors.primaryFutureBlueColor,
              ),
            ),
            child: Text(
              'Sign Out',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}
