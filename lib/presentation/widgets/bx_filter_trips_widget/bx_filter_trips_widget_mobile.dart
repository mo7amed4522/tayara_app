// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/widgets/bx_filter_trips_widget/bx_filter_trips_widget_mobile.dart
// Architecture: Presentation Layer - Filter Trips Widget (Mobile)
// Purpose: Mobile UI for filter trips screen

// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:tayara/core/theme/bx_app_colors.dart';
import 'package:una/una.dart';

class BxFilterTripsWidgetMobile extends StatelessWidget {
  const BxFilterTripsWidgetMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = UnaTheme.of(context).colorScheme;
    final textTheme = UnaTheme.of(context).textTheme;

    return UnaScaffold(
      backgroundColor: colorScheme.background,
      appBar: UnaAppBar(
        title: Text(
          'Filter Trips',
          style: textTheme.h4.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.card,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Reset',
              style: TextStyle(
                color: BxAppColors.primary,
                fontFamily: 'lao-mn',
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Destination filter
            _filterSection(context, 'Destination'),
            const SizedBox(height: 8),
            _filterChips(context, ['All', 'Bali', 'Paris', 'Tokyo', 'Dubai']),
            const SizedBox(height: 20),
            // Price range
            _filterSection(context, 'Price Range'),
            const SizedBox(height: 12),
            _priceRangeSlider(context),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('\$0', style: textTheme.p),
                Text('\$5,000+', style: textTheme.p),
              ],
            ),
            const SizedBox(height: 20),
            // Duration
            _filterSection(context, 'Duration'),
            const SizedBox(height: 8),
            _filterChips(context, ['Any', '1-3 Days', '4-7 Days', '8+ Days']),
            const SizedBox(height: 20),
            // Rating
            _filterSection(context, 'Minimum Rating'),
            const SizedBox(height: 8),
            _ratingChips(context),
            const SizedBox(height: 20),
            // Trip type
            _filterSection(context, 'Trip Type'),
            const SizedBox(height: 8),
            _filterChips(context, [
              'All',
              'Adventure',
              'Beach',
              'Cultural',
              'Family',
            ]),
            const SizedBox(height: 32),
            // Apply button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: UnaButton(
                onPressed: () {},
                child: const Text(
                  'Apply Filters',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'lao-mn',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterSection(BuildContext context, String title) {
    return Text(
      title,
      style: UnaTheme.of(context).textTheme.h4
          .copyWith(fontWeight: FontWeight.bold, fontFamily: 'lao-mn'),
    );
  }

  Widget _filterChips(BuildContext context, List<String> items) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((item) {
          final isFirst = item == items.first;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(item, style: const TextStyle(fontFamily: 'lao-mn')),
              selected: isFirst,
              onSelected: (_) {},
              backgroundColor: UnaTheme.of(context).colorScheme.card,
              selectedColor: BxAppColors.primary.withOpacity(0.12),
              checkmarkColor: BxAppColors.primary,
              labelStyle: TextStyle(
                color: isFirst
                    ? BxAppColors.primary
                    : UnaTheme.of(context).colorScheme.cardForeground,
                fontWeight: isFirst ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _priceRangeSlider(BuildContext context) {
    return Slider(
      value: 0.5,
      min: 0,
      max: 1,
      activeColor: BxAppColors.primary,
      onChanged: (_) {},
    );
  }

  Widget _ratingChips(BuildContext context) {
    return Row(
      children: [4, 3, 2, 1].map((stars) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: FilterChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...List.generate(
                  stars,
                  (_) => const Icon(Icons.star, size: 14, color: Colors.amber),
                ),
                const SizedBox(width: 4),
                Text('$stars+', style: UnaTheme.of(context).textTheme.small),
              ],
            ),
            selected: stars == 4,
            onSelected: (_) {},
            backgroundColor: UnaTheme.of(context).colorScheme.card,
            selectedColor: BxAppColors.primary.withOpacity(0.12),
            checkmarkColor: BxAppColors.primary,
          ),
        );
      }).toList(),
    );
  }
}
