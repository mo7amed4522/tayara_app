// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_error_screen/bx_error_screen.dart
// Architecture: Presentation Layer - Error Screen
// Purpose: Screen that delegates to mobile/tablet error widgets

import 'package:material_ui/material_ui.dart';
import 'package:una/una.dart';

class BxErrorScreen extends StatelessWidget {
  const BxErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const UnaScaffold(body: SizedBox.shrink());
  }
}
