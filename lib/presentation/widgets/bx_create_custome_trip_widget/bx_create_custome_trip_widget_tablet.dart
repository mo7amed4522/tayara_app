// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_create_custome_trip_widget/bx_create_custome_trip_widget_tablet.dart
// Architecture: Presentation Layer - Create Custom Trip Widget (Tablet)
// Purpose: Tablet UI for custom trip builder (Two-pane layout)

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/core/theme/bx_app_colors.dart';
import 'package:tayara/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_bloc.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/widget/bx_create_your_destination_widget.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/widget/bx_flights_hotels_widget.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/widget/bx_activities_widget.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/widget/bx_itinerary_widget.dart';
import 'package:tayara/presentation/widgets/bx_create_custome_trip_widget/widget/bx_review_widget.dart';

class BxCreateCustomTripWidgetTablet extends StatelessWidget {
  const BxCreateCustomTripWidgetTablet({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.background,
      appBar: AppBar(
        title: const Text(
          'Custom Trip Planning',
          style: TextStyle(fontFamily: 'lao-mn', fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body:
          BlocBuilder<
            BxCreateCustomTripScreenControllerBloc,
            BxCreateCustomTripScreenControllerState
          >(
            builder: (context, state) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Pane: Steps
                  Container(
                    width: 250,
                    padding: const EdgeInsets.all(24),
                    color: Colors.grey.shade50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Steps',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'lao-mn',
                          ),
                        ),
                        const SizedBox(height: 16),
                        _TabletStepItem(
                          number: 1,
                          title: 'Destination',
                          isActive: state.currentStep == 1,
                          isDone: state.currentStep > 1,
                          onTap: () => context
                              .read<BxCreateCustomTripScreenControllerBloc>()
                              .add(const BxGoToStep(1)),
                        ),
                        _TabletStepItem(
                          number: 2,
                          title: 'Flights & Hotels',
                          isActive: state.currentStep == 2,
                          isDone: state.currentStep > 2,
                          onTap: () => context
                              .read<BxCreateCustomTripScreenControllerBloc>()
                              .add(const BxGoToStep(2)),
                        ),
                        _TabletStepItem(
                          number: 3,
                          title: 'Activities',
                          isActive: state.currentStep == 3,
                          isDone: state.currentStep > 3,
                          onTap: () => context
                              .read<BxCreateCustomTripScreenControllerBloc>()
                              .add(const BxGoToStep(3)),
                        ),
                        _TabletStepItem(
                          number: 4,
                          title: 'Itinerary',
                          isActive: state.currentStep == 4,
                          isDone: state.currentStep > 4,
                          onTap: () => context
                              .read<BxCreateCustomTripScreenControllerBloc>()
                              .add(const BxGoToStep(4)),
                        ),
                        _TabletStepItem(
                          number: 5,
                          title: 'Review',
                          isActive: state.currentStep == 5,
                          isDone: state.currentStep > 5,
                          onTap: () => context
                              .read<BxCreateCustomTripScreenControllerBloc>()
                              .add(const BxGoToStep(5)),
                        ),
                      ],
                    ),
                  ),
                  // Right Pane: Content
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: IndexedStack(
                            index: state.currentStep - 1,
                            children: const [
                              BxCreateYourDestinationWidget(),
                              BxFlightsHotelsWidget(),
                              BxActivitiesWidget(),
                              BxItineraryWidget(),
                              BxReviewWidget(),
                            ],
                          ),
                        ),
                        // Bottom Bar for Tablet
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              top: BorderSide(color: Colors.grey.shade200),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Total Estimate',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    BxCreateCustomTripScreenControllerState
                                        .formatPrice(
                                          state.getTotalEstimate(),
                                        ),
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: BxAppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                              if (state.currentStep < 5)
                                ElevatedButton(
                                  onPressed: () => context
                                      .read<
                                        BxCreateCustomTripScreenControllerBloc
                                      >()
                                      .add(BxGoToStep(state.currentStep + 1)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: BxAppColors.primary,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 48,
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Next Step',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'lao-mn',
                                    ),
                                  ),
                                )
                              else
                                ElevatedButton(
                                  onPressed: () => context
                                      .read<
                                        BxCreateCustomTripScreenControllerBloc
                                      >()
                                      .add(const BxSubmitBookingRequest()),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: BxAppColors.primary,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 48,
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Request booking',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'lao-mn',
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
    );
  }
}

class _TabletStepItem extends StatelessWidget {
  final int number;
  final String title;
  final bool isActive;
  final bool isDone;
  final VoidCallback onTap;
  const _TabletStepItem({
    required this.number,
    required this.title,
    required this.isActive,
    required this.isDone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isActive || isDone
                    ? BxAppColors.primary
                    : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: isDone
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : Text(
                      '$number',
                      style: TextStyle(
                        color: isActive ? Colors.white : Colors.grey.shade700,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive ? BxAppColors.primary : Colors.grey.shade800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
