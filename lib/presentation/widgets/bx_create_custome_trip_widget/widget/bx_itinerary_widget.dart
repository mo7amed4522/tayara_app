// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_create_custome_trip_widget/widget/bx_itinerary_widget.dart
// Architecture: Presentation Layer - Custom Trip Step 4
// Purpose: Itinerary builder UI

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tayara/core/theme/bx_app_colors.dart';
import 'package:tayara/domain/model/response/bx_get_custom_trip_model_response.dart';
import 'package:tayara/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_bloc.dart';

class BxItineraryWidget extends StatelessWidget {
  const BxItineraryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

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

        final days = state.itinerary.keys.toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Plan Your Days',
                style: tt.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'lao-mn',
                ),
              ),
              const SizedBox(height: 16),

              ...List.generate(days.length, (index) {
                final day = days[index];
                final activities = state.itinerary[day] ?? [];
                final dayTitle = state.itineraryDayTitle(index);
                final dateStr = state.dayDateLabel(index);

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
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
                            '$day - $dayTitle',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            dateStr,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Selected Activities for the day
                      ...activities.map(
                        (act) => Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: BxAppColors.primary.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: BxAppColors.primary.withOpacity(0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: BxAppColors.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  act,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => context
                                    .read<
                                      BxCreateCustomTripScreenControllerBloc
                                    >()
                                    .add(
                                      BxRemoveActivityFromItinerary(day, act),
                                    ),
                                child: const Icon(
                                  Icons.close,
                                  size: 18,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Add Activity Button
                      GestureDetector(
                        onTap: () => _showAddActivityBottomSheet(
                          context,
                          day,
                          state.activityItems,
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.grey.shade300,
                              style: BorderStyle.solid,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add, color: Colors.grey.shade600),
                              const SizedBox(width: 4),
                              Text(
                                'Add Another Activity',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  void _showAddActivityBottomSheet(
    BuildContext context,
    String day,
    List<BxCustomTripActivityItem> availableActivities,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Select Activity',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'lao-mn',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...availableActivities.map((activity) {
                final title = activity.title ?? '';
                return ListTile(
                  title: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  trailing: Text(
                    BxCreateCustomTripScreenControllerState.formatPrice(
                      activity.price,
                    ),
                    style: const TextStyle(
                      color: BxAppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    context.read<BxCreateCustomTripScreenControllerBloc>().add(
                      BxAddActivityToItinerary(day, title),
                    );
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }
}
