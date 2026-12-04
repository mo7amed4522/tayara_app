// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_booking_detail_screen/bx_booking_detail_screen.dart
// Architecture: Presentation Layer - Booking Detail Screen
// Purpose: Screen that delegates to mobile/tablet booking detail widgets
// Accepts 'status' argument: 'pending', 'confirmed', or 'expired'

import 'package:material_ui/material_ui.dart';
import 'package:una/una.dart';
import 'package:tayara/presentation/widgets/bx_booking_detail_widget/bx_booking_detail_widget_mobile.dart';
import 'package:tayara/presentation/widgets/bx_booking_detail_widget/bx_booking_detail_widget_tablet.dart';

class BxBookingDetailScreen extends StatelessWidget {
  final String status;

  const BxBookingDetailScreen({super.key, this.status = 'pending'});

  @override
  Widget build(BuildContext context) {
    return UnaScaffold(
      body: ResponsiveBuilder(
        builder: (context, breakpoint) =>
            breakpoint >= UnaTheme.of(context).breakpoints.sm
            ? BxBookingDetailWidgetTablet(status: status)
            : BxBookingDetailWidgetMobile(status: status),
      ),
    );
  }
}
