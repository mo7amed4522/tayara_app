// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_review_travelers_screen/bx_review_travelers_screen.dart
// Architecture: Presentation Layer - Review Travelers Screen
// Purpose: Screen that delegates to mobile/tablet review travelers widgets

import 'package:material_ui/material_ui.dart';
import 'package:una/una.dart';
import 'package:tayara/presentation/widgets/bx_review_travelers_widget/bx_review_travelers_widget_mobile.dart';
import 'package:tayara/presentation/widgets/bx_review_travelers_widget/bx_review_travelers_widget_tablet.dart';

class BxReviewTravelersScreen extends StatelessWidget {
  const BxReviewTravelersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UnaScaffold(
      body: ResponsiveBuilder(
        builder: (context, breakpoint) =>
            breakpoint >= UnaTheme.of(context).breakpoints.sm
            ? const BxReviewTravelersWidgetTablet()
            : const BxReviewTravelersWidgetMobile(),
      ),
    );
  }
}
