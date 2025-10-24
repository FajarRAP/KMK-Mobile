import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/configs/assets/app_vectors.dart';
import '../../core/configs/router/app_router.dart';
import '../../core/configs/theme/app_colors.dart';
import '../../core/presentation/blocs/network_info/network_info_cubit.dart';
import '../../core/presentation/blocs/theme/theme_bloc.dart';
import '../../core/shared/shared_methods.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';

class MainWrapperWidget extends StatefulWidget {
  const MainWrapperWidget({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<MainWrapperWidget> createState() => _MainWrapperWidgetState();
}

class _MainWrapperWidgetState extends State<MainWrapperWidget> {
  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/notification')) return 1;
    if (location.startsWith('/profile')) return 2;
    return 0;
  }

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.goNamed(dashboardRoute);
        break;
      case 1:
        context.goNamed(notificationRoute);
        break;
      case 2:
        context.goNamed(profileRoute);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _calculateSelectedIndex(context);

    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          bloc: context.read<AuthBloc>(),
          listenWhen: (previous, current) =>
              current is TokenExpired || current is LogoutLoaded,
          listener: (context, state) {
            if (state is TokenExpired) {
              context.goNamed(loginRoute);
            }

            if (state is TokenExpired || state is LogoutLoaded) {
              context.read<ThemeBloc>().add(ResetThemeEvent());
            }
          },
        ),
        BlocListener<NetworkInfoCubit, NetworkInfoState>(
          bloc: context.read<NetworkInfoCubit>(),
          listener: (context, state) {
            if (state is HasInternetConnection) {
              const message = 'Online now. Data synced.';
              successFlushbar(message).show(context);
            }

            if (state is NoInternetConnection) {
              const message =
                  'No internet connection found. Data may be outdated.';
              dangerFlushbar(message).show(context);
            }
          },
        )
      ],
      child: BlocBuilder<DashboardBloc, DashboardState>(
        buildWhen: (previous, current) => current is FetchDashboardSummaries,
        builder: (context, state) {
          return Stack(
            children: [
              Scaffold(
                bottomNavigationBar: buildNavBar(context, selectedIndex),
                body: widget.child,
              ),
              if (state is FetchDashboardSummariesLoading)
                Container(
                  alignment: Alignment.center,
                  color: AppColors.whiteGradientColor.withValues(alpha: 0.3),
                  child: const CircularProgressIndicator(strokeWidth: 5),
                ),
            ],
          );
        },
      ),
    );
  }

  Container buildNavBar(BuildContext context, int selectedIndex) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.colors.greyBorderColor, width: 0.8),
        ),
      ),
      child: NavigationBar(
        height: 87,
        backgroundColor: context.colors.titleColor,
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) => _onItemTapped(context, index),
        destinations: [
          // Label 'Dashboard'
          Stack(
            children: [
              NavigationDestination(
                icon: SvgPicture.asset(
                  AppVectors.dashboardIcon,
                  colorFilter: ColorFilter.mode(
                    context.colors.navbarIconColor,
                    BlendMode.srcIn,
                  ),
                ),
                label: 'Dashboard',
                selectedIcon: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withValues(alpha: 0.7),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppVectors.selectedDashboardIcon,
                    colorFilter: ColorFilter.mode(
                      context.colors.focusedColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              selectedIndex == 0
                  ? Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: 30,
                        height: 5,
                        decoration: BoxDecoration(
                          color: context.colors.focusedColor,
                          borderRadius: const BorderRadius.only(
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
                  textColor: Colors.white,
                  textStyle: const TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  offset: const Offset(12, -10),
                  child: SvgPicture.asset(
                    AppVectors.notificationIcon,
                    colorFilter: ColorFilter.mode(
                      context.colors.navbarIconColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                label: 'Notification',
                selectedIcon: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withValues(alpha: 0.7),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: Badge.count(
                    count: 2,
                    backgroundColor: AppColors.badgeColor,
                    textColor: Colors.white,
                    textStyle: const TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    offset: const Offset(12, -10),
                    child: SvgPicture.asset(
                      AppVectors.selectedNotificationIcon,
                      colorFilter: ColorFilter.mode(
                        context.colors.focusedColor,
                        BlendMode.srcIn,
                      ),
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
                        decoration: BoxDecoration(
                          color: context.colors.focusedColor,
                          borderRadius: const BorderRadius.only(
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
                icon: SvgPicture.asset(
                  AppVectors.profileIcon,
                  colorFilter: ColorFilter.mode(
                    context.colors.navbarIconColor,
                    BlendMode.srcIn,
                  ),
                ),
                label: 'Profile',
                selectedIcon: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryPurple.withValues(alpha: 0.7),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppVectors.selectedProfileIcon,
                    colorFilter: ColorFilter.mode(
                      context.colors.focusedColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              selectedIndex == 2
                  ? Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: 30,
                        height: 5,
                        decoration: BoxDecoration(
                          color: context.colors.focusedColor,
                          borderRadius: const BorderRadius.only(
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
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              color: context.colors.focusedColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            );
          }
          return TextStyle(
            color: context.colors.navbarTitleColor,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          );
        }),
        indicatorColor: Colors.transparent,
      ),
    );
  }
}
