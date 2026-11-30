// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_create_custome_trip_widget/bx_create_custome_trip_widget_mobile.dart
// Architecture: Presentation Layer - Create Custom Trip Widget (Mobile)
// Purpose: Mobile UI for custom trip builder — Figma design, no business logic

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

class BxCreateCustomTripWidgetMobile extends StatelessWidget {
  const BxCreateCustomTripWidgetMobile({super.key});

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
        leading:
            BlocBuilder<
              BxCreateCustomTripScreenControllerBloc,
              BxCreateCustomTripScreenControllerState
            >(
              builder: (context, state) {
                return IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    if (state.currentStep > 1) {
                      context
                          .read<BxCreateCustomTripScreenControllerBloc>()
                          .add(BxGoToStep(state.currentStep - 1));
                    } else {
                      Navigator.of(context).maybePop();
                    }
                  },
                );
              },
            ),
      ),
      body:
          BlocBuilder<
            BxCreateCustomTripScreenControllerBloc,
            BxCreateCustomTripScreenControllerState
          >(
            builder: (context, state) {
              return Column(
                children: [
                  // Header Banner
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [BxAppColors.primary, BxAppColors.primaryLight],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Build Your Own Trip',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'lao-mn',
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Customize every detail to match your preferences',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.88),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Step Indicator
                  _StepIndicator(currentStep: state.currentStep),

                  // Content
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
                ],
              );
            },
          ),
      bottomNavigationBar:
          BlocBuilder<
            BxCreateCustomTripScreenControllerBloc,
            BxCreateCustomTripScreenControllerState
          >(
            builder: (context, state) {
              if (state.status != BxCreateCustomTripStatus.success) {
                return const SizedBox.shrink();
              }
              if (state.currentStep == 5 && !state.isBookingSuccess) {
                return _BottomBar(
                  total: BxCreateCustomTripScreenControllerState.formatPrice(
                    state.getTotalEstimate(),
                  ),
                  buttonText: 'Request booking',
                  onTap: () => context
                      .read<BxCreateCustomTripScreenControllerBloc>()
                      .add(const BxSubmitBookingRequest()),
                );
              } else if (state.currentStep != 5) {
                return _BottomBar(
                  total: BxCreateCustomTripScreenControllerState.formatPrice(
                    state.getTotalEstimate(),
                  ),
                  buttonText: 'Next Step',
                  onTap: () => context
                      .read<BxCreateCustomTripScreenControllerBloc>()
                      .add(BxGoToStep(state.currentStep + 1)),
                );
              }
              return const SizedBox.shrink();
            },
          ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final labels = [
      'Destination',
      'Flights\nHotels',
      'Activities',
      'Itinerary',
      'Review',
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(5, (index) {
          final stepNum = index + 1;
          final isActive = stepNum == currentStep;
          final isCompleted = stepNum < currentStep;

          return Expanded(
            child: GestureDetector(
              onTap: () => context
                  .read<BxCreateCustomTripScreenControllerBloc>()
                  .add(BxGoToStep(stepNum)),
              child: Column(
                children: [
                  Row(
                    children: [
                      if (index != 0)
                        Expanded(
                          child: Divider(
                            color: isCompleted || isActive
                                ? BxAppColors.primary
                                : Colors.grey.shade300,
                            thickness: 1,
                          ),
                        ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: isActive || isCompleted
                              ? BxAppColors.primary
                              : Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '$stepNum',
                          style: TextStyle(
                            color: isActive || isCompleted
                                ? Colors.white
                                : Colors.grey.shade600,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (index != 4)
                        Expanded(
                          child: Divider(
                            color: isCompleted
                                ? BxAppColors.primary
                                : Colors.grey.shade300,
                            thickness: 1,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      color: isActive || isCompleted
                          ? BxAppColors.primary
                          : Colors.grey.shade600,
                      fontWeight: isActive
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final String total;
  final String buttonText;
  final VoidCallback onTap;
  const _BottomBar({
    required this.total,
    required this.buttonText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity, // Ensure the Row has bounded width
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total Estimate',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  Text(
                    total,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: BxAppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16), // Add spacing
              Expanded(
                // <--- FIX: Constrain the button width
                child: ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BxAppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    buttonText,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'lao-mn',
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
