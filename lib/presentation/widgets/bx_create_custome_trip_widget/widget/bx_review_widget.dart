// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_create_custome_trip_widget/widget/bx_review_widget.dart
// Architecture: Presentation Layer - Custom Trip Step 5
// Purpose: Review and Confirm UI

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/core/theme/bx_app_colors.dart';
import 'package:tayara/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_bloc.dart';

class BxReviewWidget extends StatelessWidget {
  const BxReviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    const price = BxCreateCustomTripScreenControllerState.formatPrice;

    return BlocListener<
      BxCreateCustomTripScreenControllerBloc,
      BxCreateCustomTripScreenControllerState
    >(
      listenWhen: (prev, curr) =>
          prev.isBookingSuccess != curr.isBookingSuccess &&
          curr.isBookingSuccess,
      listener: (context, state) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5E9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.green, size: 40),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Booking Request Sent!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'lao-mn',
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'We\'ll contact you within 6 hours with your custom trip details and final pricing.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(ctx); // Close dialog
                      Navigator.of(context).popUntil(
                        (route) => route.isFirst,
                      ); // Back to Home Screen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BxAppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Got it!',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'lao-mn',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child:
            BlocBuilder<
              BxCreateCustomTripScreenControllerBloc,
              BxCreateCustomTripScreenControllerState
            >(
              builder: (context, state) {
                if (state.status == BxCreateCustomTripStatus.initial ||
                    state.status == BxCreateCustomTripStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.status == BxCreateCustomTripStatus.failure) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            state.errorMessage ?? 'Failed to load custom trip.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey.shade700),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () => context
                                .read<
                                  BxCreateCustomTripScreenControllerBloc
                                >()
                                .add(
                                  BxLoadCustomTripModel(
                                    state.destinationCountryId ?? 0,
                                  ),
                                ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: BxAppColors.primary,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final requirements = state.requirements;
                final flightPrice = price(state.flightPricePerPassenger);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Review & Confirm',
                      style: tt.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'lao-mn',
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Flights Card
                    _ReviewCard(
                      title: 'Flights',
                      onEdit: () => context
                          .read<BxCreateCustomTripScreenControllerBloc>()
                          .add(const BxGoToStep(2)),
                      child: Column(
                        children: [
                          _RowItem(
                            label: 'Outbound: ${state.selectedFlightClass}',
                            value: flightPrice,
                          ),
                          _RowItem(
                            label: 'Return: ${state.selectedFlightClass}',
                            value: flightPrice,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Accommodation Card
                    _ReviewCard(
                      title: 'Accommodation',
                      onEdit: () => context
                          .read<BxCreateCustomTripScreenControllerBloc>()
                          .add(const BxGoToStep(2)),
                      child: _RowItem(
                        label:
                            '${state.selectedHotelCategory} (${state.hotelNights} nights)',
                        value: price(state.hotelEstimate),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Activities Card
                    _ReviewCard(
                      title: 'Activities & Itinerary',
                      onEdit: () => context
                          .read<BxCreateCustomTripScreenControllerBloc>()
                          .add(const BxGoToStep(3)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (state.selectedActivities.isEmpty)
                            const Text('No activities selected'),
                          ...state.selectedActivities.map(
                            (act) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    act,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    price(state.activityPrice(act)),
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Documents Required
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Documents Required for This Trip',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Most travelers complete this in 2-3 minutes',
                            style: TextStyle(color: Colors.green, fontSize: 12),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 16,
                            runSpacing: 12,
                            children: requirements
                                .map(
                                  (requirement) => _DocItem(
                                    label: requirement.travelerField ?? '',
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: BxAppColors.primary.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.info_outline,
                                  color: BxAppColors.primary,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: Text(
                                    'Traveler details will be requested after payment to issue your tickets.',
                                    style: TextStyle(
                                      color: BxAppColors.primary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Price Breakdown
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Price Breakdown',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _RowItem(
                            label: 'Flights (2 passengers)',
                            value: price(state.flightEstimate),
                          ),
                          _RowItem(
                            label: 'Hotel (${state.hotelNights} nights)',
                            value: price(state.hotelEstimate),
                          ),
                          _RowItem(
                            label: 'Activities',
                            value: price(state.activitiesEstimate),
                          ),
                          _RowItem(
                            label: 'Add-ons',
                            value: price(state.addOnsEstimate),
                          ),
                          const Divider(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Estimate',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                price(state.getTotalEstimate()),
                                style: const TextStyle(
                                  color: BxAppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                );
              },
            ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String title;
  final VoidCallback onEdit;
  final Widget child;
  const _ReviewCard({
    required this.title,
    required this.onEdit,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              TextButton(
                onPressed: onEdit,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                ),
                child: const Text(
                  'Edit',
                  style: TextStyle(color: BxAppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _RowItem extends StatelessWidget {
  final String label;
  final String value;
  const _RowItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _DocItem extends StatelessWidget {
  final String label;
  const _DocItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle, color: BxAppColors.primary, size: 18),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}
