// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_home_widget/bx_home_widget_mobile.dart
// Architecture: Presentation Layer - Bx Home Widget
// Purpose: Mobile home screen with a una bottom navigation bar and PageView

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/presentation/bloc/bx_home_screen_controller/bx_home_screen_controller_bloc.dart';
import 'package:tayara/presentation/views/bx_booking_bottom_screen/bx_booking_bottom_screen_mobile.dart';
import 'package:tayara/presentation/views/bx_explore_bottom_screen/bx_explore_bottom_screen_mobile.dart';
import 'package:tayara/presentation/views/bx_home_bottom_screen/bx_home_bottom_screen_mobile.dart';
import 'package:tayara/presentation/views/bx_profile_bottom_screen/bx_profile_bottom_screen_mobile.dart';
import 'package:una/una.dart';

/// Mobile home screen with a una [UnaBottomNavigationBar].
class BxHomeWidgetMobile extends StatefulWidget {
  const BxHomeWidgetMobile({super.key});

  @override
  State<BxHomeWidgetMobile> createState() => _BxHomeWidgetMobileState();
}

class _BxHomeWidgetMobileState extends State<BxHomeWidgetMobile> {
  late final PageController _pageController;

  static const List<UnaNavigationDestination> _destinations = [
    UnaNavigationDestination(
      icon: PhosphorIcon(PhosphorIconsRegular.house),
      selectedIcon: PhosphorIcon(PhosphorIconsFill.house),
      label: 'Home',
    ),
    UnaNavigationDestination(
      icon: PhosphorIcon(PhosphorIconsRegular.squaresFour),
      selectedIcon: PhosphorIcon(PhosphorIconsFill.squaresFour),
      label: 'Explore',
    ),
    UnaNavigationDestination(
      icon: PhosphorIcon(PhosphorIconsRegular.calendarCheck),
      selectedIcon: PhosphorIcon(PhosphorIconsFill.calendarCheck),
      label: 'Bookings',
    ),
    UnaNavigationDestination(
      icon: PhosphorIcon(PhosphorIconsRegular.user),
      selectedIcon: PhosphorIcon(PhosphorIconsFill.user),
      label: 'Profile',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    context.read<BxHomeScreenControllerBloc>().add(
      BxChangeHomeTab(tabIndex: index),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BxHomeScreenControllerBloc, BxHomeScreenControllerState>(
      builder: (context, state) {
        return UnaScaffold(
          body: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              context.read<BxHomeScreenControllerBloc>().add(
                BxChangeHomeTab(tabIndex: index),
              );
            },
            children: const [
              BxHomeBottomScreenMobile(),
              BxExploreBottomScreenMobile(),
              BxBookingBottomScreenMobile(),
              BxProfileBottomScreenMobile(),
            ],
          ),
          bottomNavigationBar: UnaBottomNavigationBar(
            selectedIndex: state.selectedIndex,
            onDestinationSelected: _onTabChanged,
            showLabels: true,
            floating: true,
            destinations: _destinations,
          ),
        );
      },
    );
  }
}
