import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kmk/common/bloc/bottom_nav_cubit.dart';
import 'package:kmk/common/bloc/theme_mode_switch_cubit.dart';
import 'package:kmk/core/configs/assets/app_vectors.dart';
import 'package:kmk/core/configs/theme/app_colors.dart';
import 'package:kmk/features/dashboard/presentation/pages/dashboard_page.dart';

class MainWrapperWidget extends StatefulWidget {
  const MainWrapperWidget({super.key});

  @override
  State<MainWrapperWidget> createState() => _MainWrapperWidgetState();
}

class _MainWrapperWidgetState extends State<MainWrapperWidget> {
  final pageController = PageController();
  final mainPages = [const DashboardPage()];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void onPageChanged(int index) {
    context.read<BottomNavCubit>().changeSelectedIndex(index);
  }

  void onSwitchChanged(bool value) {
    context.read<ThemeModeSwitchCubit>().changeSwitchValue(value);
  }

  void onNavbarItemTapped(int index) {
    context.read<BottomNavCubit>().changeSelectedIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      bottomNavigationBar: buildNavBar(),
      body: buildBody(),
    );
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
            onDestinationSelected: (index) => onNavbarItemTapped(index),
            destinations: [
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

  AppBar buildAppBar() {
    return AppBar(
      title: const Text('Dashboard'),
      backgroundColor: Colors.black,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryPurple, AppColors.primaryBlue],
          ),
        ),
      ),
      actions: [
        BlocBuilder<ThemeModeSwitchCubit, bool>(
          builder: (context, value) {
            return Switch(
              value: value,
              onChanged: (value) => onSwitchChanged(value),
              thumbIcon: const WidgetStateProperty<Icon>.fromMap(
                <WidgetStatesConstraint, Icon>{
                  WidgetState.selected: Icon(
                    Icons.light_mode,
                    color: Colors.white,
                  ),
                  WidgetState.any: Icon(Icons.dark_mode, color: Colors.white),
                },
              ),
              activeTrackColor: AppColors.activeTrackColor,
              activeColor: AppColors.activeThumbColor,
              inactiveTrackColor: AppColors.inActiveTrackColor,
              inactiveThumbColor: AppColors.inActiveThumbColor,
              trackOutlineColor: const WidgetStatePropertyAll(
                Colors.transparent,
              ),
            );
          },
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: buildDataFilter(),
      ),
    );
  }

  PageView buildBody() {
    return PageView(
      onPageChanged: (index) => onPageChanged(index),
      controller: pageController,
      children: mainPages,
    );
  }

  Container buildDataFilter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 40,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          const Text(
            'Data displayed for april 29, 2025 - April 29, 2025',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.softGreyColor,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.02,
            ),
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.softGreyColor),
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        offset: const Offset(2, 2),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Weekly',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SvgPicture.asset(AppVectors.calendarIcon),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.softGreyColor),
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        offset: const Offset(2, 2),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Monthly',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SvgPicture.asset(AppVectors.calendarIcon),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.softGreyColor),
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        offset: const Offset(2, 2),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Custom',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SvgPicture.asset(AppVectors.calendarIcon),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
