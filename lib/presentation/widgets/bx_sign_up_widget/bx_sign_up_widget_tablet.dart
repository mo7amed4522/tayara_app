// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_sign_up_widget/bx_sign_up_widget_tablet.dart
// Architecture: Presentation Layer - Sign Up Widget (Tablet)
// Purpose: Tablet UI for sign up screen — Figma design, no business logic

import 'package:material_ui/material_ui.dart';

import 'bx_sign_up_widget_mobile.dart';

import 'package:una/una.dart';

class BxSignUpWidgetTablet extends StatelessWidget {
  const BxSignUpWidgetTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return UnaScaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: const BxSignUpWidgetMobile(),
        ),
      ),
    );
  }
}
