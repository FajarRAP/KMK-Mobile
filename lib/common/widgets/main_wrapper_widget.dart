import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/common/bloc/bottom_nav_cubit.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:kmk/features/notification/presentation/pages/notification_page.dart';
import 'package:kmk/features/profile/presentation/pages/profile_page.dart';

class MainWrapperWidget extends StatefulWidget {
  const MainWrapperWidget({super.key});

  @override
  State<MainWrapperWidget> createState() => _MainWrapperWidgetState();
}

class _MainWrapperWidgetState extends State<MainWrapperWidget> {
  final pageController = PageController();
  final mainPages = [
    const DashboardPage(),
    const NotificationPage(),
    const ProfilePage(),
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void onPageChanged(int index) {
    context.read<BottomNavCubit>().changeSelectedIndex(index);
  }

  void onNavbarItemTapped(int index) {
    context.read<BottomNavCubit>().changeSelectedIndex(index);
  }

  // void onWeeklyDateFilterTapped() {
  //   final currentDateTime = DateTime.now();
  //   showDateRangePicker(
  //     context: context,
  //     firstDate: DateTime(currentDateTime.year - 5),
  //     lastDate: DateTime(currentDateTime.year + 5),
  //     initialDateRange: DateTimeRange(
  //       end: currentDateTime.add(const Duration(days: 6)),
  //       start: currentDateTime,
  //     ),
  //     builder: (context, child) {
  //       return Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           ClipRRect(
  //             borderRadius: BorderRadiusGeometry.circular(30),
  //             child: SizedBox(width: 300, height: 600, child: child),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(bottomNavigationBar: buildNavBar(), body: buildBody());
  }

  Container buildNavBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.greyBorderColor, width: 0.8),
        ),
      ),
      child: BlocBuilder<BottomNavCubit, int>(
        builder: (context, selectedIndex) {
          return NavigationBar(
            height: 87,
            backgroundColor: Colors.white,
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              onNavbarItemTapped(index);
              pageController.jumpToPage(index);
            },
            destinations: [
              // Label 'Dashboard'
              Stack(
                children: [
                  NavigationDestination(
                    icon: SvgPicture.asset(AppVectors.dashboardIcon),
                    label: 'Dashboard',
                    selectedIcon: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryPurple.withValues(
                              alpha: 0.7,
                            ),
                            blurRadius: 30,
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(AppVectors.selectedDashboardIcon),
                    ),
                  ),
                  selectedIndex == 0
                      ? Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            width: 30,
                            height: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.focusedColor,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(5),
                                bottomRight: Radius.circular(5),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
              // Label 'Notification'
              Stack(
                children: [
                  NavigationDestination(
                    icon: Badge.count(
                      count: 2,
                      backgroundColor: AppColors.badgeColor,
                      textStyle: const TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      offset: const Offset(12, -10),
                      child: SvgPicture.asset(AppVectors.notificationIcon),
                    ),
                    label: 'Notification',
                    selectedIcon: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryPurple.withValues(
                              alpha: 0.7,
                            ),
                            blurRadius: 30,
                          ),
                        ],
                      ),
                      child: Badge.count(
                        count: 2,
                        backgroundColor: AppColors.badgeColor,
                        textStyle: const TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                        offset: const Offset(12, -10),
                        child: SvgPicture.asset(
                          AppVectors.selectedNotificationIcon,
                        ),
                      ),
                    ),
                  ),
                  selectedIndex == 1
                      ? Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            width: 30,
                            height: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.focusedColor,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(5),
                                bottomRight: Radius.circular(5),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
              // Label Profile
              Stack(
                children: [
                  NavigationDestination(
                    icon: SvgPicture.asset(AppVectors.profileIcon),
                    label: 'Profile',
                    selectedIcon: Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryPurple.withValues(
                              alpha: 0.7,
                            ),
                            blurRadius: 30,
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(AppVectors.selectedProfileIcon),
                    ),
                  ),
                  selectedIndex == 2
                      ? Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            width: 30,
                            height: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.focusedColor,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(5),
                                bottomRight: Radius.circular(5),
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                ],
              ),
            ],
            maintainBottomViewPadding: true,
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((
              states,
            ) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  color: AppColors.focusedColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                );
              }
              return const TextStyle(
                color: AppColors.blackColor,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              );
            }),
            indicatorColor: Colors.transparent,
          );
        },
      ),
    );
  }

  PageView buildBody() {
    return PageView(
      onPageChanged: (index) => onPageChanged(index),
      physics: const NeverScrollableScrollPhysics(),
      controller: pageController,
      children: mainPages,
    );
  }
}
