import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/configs/assets/app_images.dart';
import '../../../../core/configs/theme/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(bottom: 30.h),
        children: [
          // Header
          SizedBox(
            height: 350.h,
            child: Stack(
              children: [
                Container(
                  height: 147.h,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primaryPurple, AppColors.primaryBlue],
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
                _buildUserProfile(),
              ],
            ),
          ),
          _buildDetailCard(),
          SizedBox(height: 192.h),
          _buildAppVersion(),
          SizedBox(height: 30.h),
          _buildButtonSignOut(),
        ],
      ),
    );
  }

  Positioned _buildUserProfile() {
    return Positioned(
      left: 0,
      top: 98.h,
      right: 0,
      child: Column(
        children: [
          // Profile pic
          Container(
            width: 125.w,
            height: 125.h,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(AppImages.profileIcon),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          // Name
          Text(
            'David Thomas Marthin',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10.h),
          // Position,
          Text(
            'ICT | Process Innovation & Maintenance',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.neutralKMKColor,
            ),
          ),
          SizedBox(height: 5.h),
          // Telephone number
          Text(
            '09178849174',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.blackKMK,
            ),
          ),
        ],
      ),
    );
  }

  Container _buildDetailCard() {
    return Container(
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
                'K6',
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
                'Male',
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
    );
  }

  Text _buildAppVersion() {
    return Text(
      'Version 1.0.1',
      style: TextStyle(fontSize: 12.sp, color: AppColors.softGreyColor),
      textAlign: TextAlign.center,
    );
  }

  Padding _buildButtonSignOut() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: SizedBox(
        height: 44.h,
        child: FilledButton(
          onPressed: () {},
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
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
    );
  }
}
