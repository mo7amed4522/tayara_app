// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/core/widgets/bx_create_as_lead_widget.dart
// Description: The country picker used by the lead form: an una search field
// over a list of una list tiles, with the flag, name and dial code.

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:flutter/widgets.dart';
import 'package:intl_phone_selector/intl_phone_selector.dart';
import 'package:una/una.dart';

class CountryPickerBottomSheet extends StatefulWidget {
  final Function(Country) onCountrySelected;
  final PhoneNumberController phoneController;

  const CountryPickerBottomSheet({
    super.key,
    required this.onCountrySelected,
    required this.phoneController,
  });

  @override
  State<CountryPickerBottomSheet> createState() =>
      _CountryPickerBottomSheetState();
}

class _CountryPickerBottomSheetState extends State<CountryPickerBottomSheet> {
  late List<Country> _filteredCountries;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredCountries = CountriesData.allCountries;
    _searchController.addListener(_filterCountries);
  }

  void _filterCountries() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredCountries = CountriesData.allCountries;
      } else {
        _filteredCountries = CountriesData.allCountries.where((country) {
          return country.name.toLowerCase().contains(query) ||
              country.dialCode.contains(query) ||
              country.code.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _select(Country country) {
    FocusScope.of(context).unfocus();
    widget.onCountrySelected(country);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = UnaTheme.of(context);
    final spacing = theme.spacing;

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.8,
      decoration: BoxDecoration(
        color: theme.colorScheme.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(theme.radius.topLeft.x * 1.5),
        ),
      ),
      child: Column(
        children: [
          // Drag handle.
          Container(
            margin: EdgeInsets.only(top: spacing.sm, bottom: spacing.sm),
            height: 4,
            width: 40,
            decoration: BoxDecoration(
              color: theme.colorScheme.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: spacing.symmetric(horizontal: 4, vertical: 1),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text('Select Country', style: theme.textTheme.h4),
            ),
          ),
          Padding(
            padding: spacing.symmetric(horizontal: 4),
            child: UnaSearchField(
              controller: _searchController,
              placeholder: const Text('Search country...'),
              onSubmitted: (_) => FocusScope.of(context).unfocus(),
            ),
          ),
          SizedBox(height: spacing.md),
          Expanded(
            child: ListView.builder(
              padding: spacing.only(bottom: 4),
              itemCount: _filteredCountries.length,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              itemBuilder: (context, index) {
                final country = _filteredCountries[index];
                final isSelected =
                    country.code == widget.phoneController.selectedCountry.code;

                return UnaListTile(
                  leading: Text(country.flagEmoji, style: theme.textTheme.h4),
                  title: Text(country.name),
                  subtitle: Text(country.dialCode),
                  selected: isSelected,
                  trailing: isSelected
                      ? Icon(
                          CupertinoIcons.check_mark_circled_solid,
                          size: 20,
                          color: theme.colorScheme.primary,
                        )
                      : null,
                  padding: spacing.symmetric(horizontal: 4, vertical: 1),
                  onTap: () => _select(country),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
