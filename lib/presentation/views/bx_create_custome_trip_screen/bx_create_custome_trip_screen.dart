// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_create_custome_trip_screen/bx_create_custome_trip_screen.dart
// Architecture: Presentation Layer - Create Custom Trip Screen
// Purpose: Screen that provides the custom trip BLoC and delegates to mobile/tablet widgets

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:una/una.dart';
import 'package:tayara/domain/usecase/bx_create_custom_trip_usecase.dart';
import 'package:tayara/domain/usecase/bx_get_custom_trip_model_usecase.dart';
import 'package:tayara/injection/bx_dependency_injector.dart';
import 'package:tayara/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_bloc.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/bx_create_custome_trip_widget_mobile.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/bx_create_custome_trip_widget_tablet.dart';

class BxCreateCustomTripScreen extends StatelessWidget {
  /// Country the custom trip template is requested for.
  final int destinationCountryId;

  const BxCreateCustomTripScreen({
    super.key,
    required this.destinationCountryId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BxCreateCustomTripScreenControllerBloc(
        getCustomTripModelUsecase: BxDependencyInjector.instance
            .get<BxGetCustomTripModelUsecase>(),
        createCustomTripUsecase: BxDependencyInjector.instance
            .get<BxCreateCustomTripUsecase>(),
      )..add(BxLoadCustomTripModel(destinationCountryId)),
      child: ResponsiveBuilder(
        builder: (context, breakpoint) =>
            breakpoint >= UnaTheme.of(context).breakpoints.sm
            ? const BxCreateCustomTripWidgetTablet()
            : const BxCreateCustomTripWidgetMobile(),
      ),
    );
  }
}
