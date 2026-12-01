// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_create_custome_trip_widget/widget/bx_flights_hotels_widget.dart
// Architecture: Presentation Layer - Custom Trip Step 2
// Purpose: Flights and Hotels selection UI

// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/core/theme/bx_app_colors.dart';
import 'package:tayara/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_bloc.dart';

class BxFlightsHotelsWidget extends StatelessWidget {
  const BxFlightsHotelsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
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
                        .read<BxCreateCustomTripScreenControllerBloc>()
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

        final hotelLevels = state.hotelLevels;
        final transportOptions = state.transportOptions;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Travel Dates
              _SectionCard(
                icon: Icons.calendar_today,
                title: 'Travel Dates',
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _DatePickerBox(
                            label: 'Departure',
                            date: state.departureDate,
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(
                                  const Duration(days: 365),
                                ),
                              );
                              if (date != null) {
                                context
                                    .read<
                                      BxCreateCustomTripScreenControllerBloc
                                    >()
                                    .add(BxUpdateTravelDates(departure: date));
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _DatePickerBox(
                            label: 'Return',
                            date: state.returnDate,
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(
                                  const Duration(days: 365),
                                ),
                              );
                              if (date != null) {
                                context
                                    .read<
                                      BxCreateCustomTripScreenControllerBloc
                                    >()
                                    .add(BxUpdateTravelDates(returnDate: date));
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text(
                          'Select dates to see duration',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const Spacer(),
                        Switch(
                          value: state.isFlexibleDates,
                          onChanged: (val) => context
                              .read<BxCreateCustomTripScreenControllerBloc>()
                              .add(BxToggleFlexibleDates(val)),
                          activeColor: BxAppColors.primary,
                        ),
                        const Text(
                          'Flexible dates',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Hotel Category
              _SectionCard(
                icon: Icons.hotel,
                title: 'Hotel Category',
                child: Column(
                  children: hotelLevels.map((level) {
                    final label = level.label ?? '';
                    return _RadioTile(
                      title: label,
                      subtitle: level.description ?? '',
                      price:
                          '${BxCreateCustomTripScreenControllerState.formatPrice(level.pricePerNight)}/night',
                      value: label,
                      groupValue: state.selectedHotelCategory,
                      onChanged: (v) => context
                          .read<BxCreateCustomTripScreenControllerBloc>()
                          .add(BxSelectHotelCategory(v, level.level)),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),

              // Flight Preferences
              _SectionCard(
                icon: Icons.flight,
                title: 'Flight Preferences',
                child: Column(
                  children: transportOptions.map((option) {
                    final label = option.label ?? '';
                    return _RadioTile(
                      title: label,
                      subtitle: option.description ?? '',
                      price:
                          BxCreateCustomTripScreenControllerState.formatPrice(
                            option.price,
                          ),
                      value: label,
                      groupValue: state.selectedFlightClass,
                      onChanged: (v) => context
                          .read<BxCreateCustomTripScreenControllerBloc>()
                          .add(BxSelectFlightClass(v, option.type)),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;
  const _SectionCard({
    required this.icon,
    required this.title,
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
            children: [
              Icon(icon, color: BxAppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  fontFamily: 'lao-mn',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _DatePickerBox extends StatelessWidget {
  final String label;
  final DateTime? date;
  final VoidCallback onTap;
  const _DatePickerBox({required this.label, this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date != null
                      ? '${date!.month}/${date!.day}/${date!.year}'
                      : '-/-/-',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Icon(Icons.calendar_month, size: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RadioTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final String value;
  final String groupValue;
  final ValueChanged<String> onChanged;
  const _RadioTile({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? BxAppColors.primary : Colors.grey.shade200,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected
              ? BxAppColors.primary.withOpacity(0.05)
              : Colors.white,
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? BxAppColors.primary : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              price,
              style: const TextStyle(
                color: BxAppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
