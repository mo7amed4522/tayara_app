// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_custom_trip_screen/bx_custom_trip_screen.dart
// Architecture: Presentation Layer - Custom Trip Screen
// Purpose: Screen that delegates to mobile/tablet custom trip planning widgets

import 'package:material_ui/material_ui.dart';
import 'package:una/una.dart';
import 'package:tayara/presentation/widgets/bx_custom_trip_widget/bx_custom_trip_widget_mobile.dart';
import 'package:tayara/presentation/widgets/bx_custom_trip_widget/bx_custom_trip_widget_tablet.dart';

class BxCustomTripScreen extends StatelessWidget {
  const BxCustomTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UnaScaffold(
      body: ResponsiveBuilder(
        builder: (context, breakpoint) =>
            breakpoint >= UnaTheme.of(context).breakpoints.sm
            ? const BxCustomTripWidgetTablet()
            : const BxCustomTripWidgetMobile(),
      ),
    );
  }
}
