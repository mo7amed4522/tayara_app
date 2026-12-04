// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_splash_screen/bx_splash_screen.dart
// Architecture: Presentation Layer - Bx Splash Screen
// Purpose: Main bx splash screen that delegates to mobile/tablet widgets

import 'package:material_ui/material_ui.dart';
import 'package:una/una.dart';
import 'package:tayara/presentation/widgets/bx_splash_widget/bx_splash_widget_mobile.dart';
import 'package:tayara/presentation/widgets/bx_splash_widget/bx_splash_widget_tablet.dart';

class BxSplashScreen extends StatelessWidget {
  const BxSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UnaScaffold(
      body: ResponsiveBuilder(
        builder: (context, breakpoint) =>
            breakpoint >= UnaTheme.of(context).breakpoints.sm
            ? const BxSplashWidgetTablet()
            : const BxSplashWidgetMobile(),
      ),
    );
  }
}
