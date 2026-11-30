// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/bloc/bx_create_custome_trip_screen_controller/bx_create_custome_trip_screen_controller_state.dart
// Architecture: Presentation Layer - Create Custom Trip Screen Controller
// Purpose: State for the custom trip builder

part of 'bx_create_custome_trip_screen_controller_bloc.dart';

enum BxCreateCustomTripStatus { initial, loading, success, failure }

class BxCreateCustomTripScreenControllerState extends Equatable {
  final BxCreateCustomTripStatus status;
  final int currentStep; // 1 to 5
  final String? errorMessage;

  // Template fetched from the API for the requested destination country
  final BxCustomTripModelData? templateData;
  final int? destinationCountryId;

  // Step 1: Destination
  final int? selectedCountryId;
  final String selectedCountry;
  final String selectedDestination;
  final String selectedDestinationCountry;

  // Step 2: Flights & Hotels
  final DateTime? departureDate;
  final DateTime? returnDate;
  final bool isFlexibleDates;
  final String selectedHotelCategory;
  final int? selectedHotelLevel;
  final String selectedFlightClass;
  final String? selectedTransportType;

  // Step 3: Activities & Add-ons
  final String selectedActivityTab;
  final List<String> selectedActivities;
  final List<String> selectedAddOns;

  // Step 4: Itinerary
  // Map of Day (e.g., 'Day 1') to List of Activity Titles
  final Map<String, List<String>> itinerary;

  // Step 5: Review
  final bool isRequestingBooking;
  final bool isBookingSuccess;

  const BxCreateCustomTripScreenControllerState({
    this.status = BxCreateCustomTripStatus.initial,
    this.currentStep = 1,
    this.errorMessage,
    this.templateData,
    this.destinationCountryId,
    this.selectedCountryId,
    this.selectedCountry = '',
    this.selectedDestination = '',
    this.selectedDestinationCountry = '',
    this.departureDate,
    this.returnDate,
    this.isFlexibleDates = false,
    this.selectedHotelCategory = '',
    this.selectedHotelLevel,
    this.selectedFlightClass = '',
    this.selectedTransportType,
    this.selectedActivityTab = 'All',
    this.selectedActivities = const [],
    this.selectedAddOns = const [],
    this.itinerary = const {},
    this.isRequestingBooking = false,
    this.isBookingSuccess = false,
  });

  BxCreateCustomTripScreenControllerState copyWith({
    BxCreateCustomTripStatus? status,
    int? currentStep,
    String? errorMessage,
    bool clearErrorMessage = false,
    BxCustomTripModelData? templateData,
    int? destinationCountryId,
    int? selectedCountryId,
    String? selectedCountry,
    String? selectedDestination,
    String? selectedDestinationCountry,
    DateTime? departureDate,
    DateTime? returnDate,
    bool? isFlexibleDates,
    String? selectedHotelCategory,
    int? selectedHotelLevel,
    String? selectedFlightClass,
    String? selectedTransportType,
    String? selectedActivityTab,
    List<String>? selectedActivities,
    List<String>? selectedAddOns,
    Map<String, List<String>>? itinerary,
    bool? isRequestingBooking,
    bool? isBookingSuccess,
  }) {
    return BxCreateCustomTripScreenControllerState(
      status: status ?? this.status,
      currentStep: currentStep ?? this.currentStep,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
      templateData: templateData ?? this.templateData,
      destinationCountryId: destinationCountryId ?? this.destinationCountryId,
      selectedCountryId: selectedCountryId ?? this.selectedCountryId,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedDestination: selectedDestination ?? this.selectedDestination,
      selectedDestinationCountry:
          selectedDestinationCountry ?? this.selectedDestinationCountry,
      departureDate: departureDate ?? this.departureDate,
      returnDate: returnDate ?? this.returnDate,
      isFlexibleDates: isFlexibleDates ?? this.isFlexibleDates,
      selectedHotelCategory:
          selectedHotelCategory ?? this.selectedHotelCategory,
      selectedHotelLevel: selectedHotelLevel ?? this.selectedHotelLevel,
      selectedFlightClass: selectedFlightClass ?? this.selectedFlightClass,
      selectedTransportType:
          selectedTransportType ?? this.selectedTransportType,
      selectedActivityTab: selectedActivityTab ?? this.selectedActivityTab,
      selectedActivities: selectedActivities ?? this.selectedActivities,
      selectedAddOns: selectedAddOns ?? this.selectedAddOns,
      itinerary: itinerary ?? this.itinerary,
      isRequestingBooking: isRequestingBooking ?? this.isRequestingBooking,
      isBookingSuccess: isBookingSuccess ?? this.isBookingSuccess,
    );
  }

  // ───────────────────────────────────────────────────────────────────────────
  // Template data accessors
  // ───────────────────────────────────────────────────────────────────────────

  /// Countries supported by this agency template.
  List<BxCustomTripCountry> get countries => templateData?.countries ?? [];

  /// Popular destinations of this agency template.
  List<BxCustomTripPopularDestination> get popularDestinations =>
      templateData?.popularDestinations ?? [];

  /// Hotel levels offered by this template.
  List<BxCustomTripHotelLevel> get hotelLevels =>
      templateData?.hotelLevels?.levels ?? [];

  /// Transport (flight) options offered by this template.
  List<BxCustomTripTransportOption> get transportOptions =>
      templateData?.transportTypes?.options ?? [];

  /// Activity items offered by this template.
  List<BxCustomTripActivityItem> get activityItems =>
      templateData?.activities?.items ?? [];

  /// Optional add-ons offered by this template.
  List<BxCustomTripAddOn> get addOns => templateData?.addOns ?? [];

  /// Documents/traveler requirements for this template.
  List<BxCustomTripRequirement> get requirements =>
      templateData?.requirements ?? [];

  /// Activity tabs: 'All' followed by every unique API category.
  List<String> get activityCategories {
    final categories = <String>['All'];
    for (final item in activityItems) {
      final category = item.category;
      if (category != null &&
          category.isNotEmpty &&
          !categories.contains(category)) {
        categories.add(category);
      }
    }
    return categories;
  }

  /// Activities visible under the currently selected tab.
  List<BxCustomTripActivityItem> get visibleActivities {
    if (selectedActivityTab == 'All') return activityItems;
    return activityItems
        .where((item) => item.category == selectedActivityTab)
        .toList();
  }

  /// Price of the activity named [title], or 0 when unknown.
  int activityPrice(String title) {
    for (final item in activityItems) {
      if (item.title == title) return item.price ?? 0;
    }
    return 0;
  }

  /// Price of the add-on named [title], or 0 when unknown.
  int addOnPrice(String title) {
    for (final item in addOns) {
      if (item.title == title) return item.price ?? 0;
    }
    return 0;
  }

  // ───────────────────────────────────────────────────────────────────────────
  // Pricing
  // ───────────────────────────────────────────────────────────────────────────

  /// Flight price per passenger based on the selected transport option.
  int get flightPricePerPassenger {
    final type = selectedTransportType;
    if (type != null) {
      for (final option in transportOptions) {
        if (option.type == type) return option.price ?? 0;
      }
    }
    for (final option in transportOptions) {
      if (option.label == selectedFlightClass) return option.price ?? 0;
    }
    return 0;
  }

  /// Hotel price per night based on the selected hotel level.
  int get hotelPricePerNight {
    final level = selectedHotelLevel;
    if (level != null) {
      for (final item in hotelLevels) {
        if (item.level == level) return item.pricePerNight ?? 0;
      }
    }
    for (final item in hotelLevels) {
      if (item.label == selectedHotelCategory) return item.pricePerNight ?? 0;
    }
    return 0;
  }

  /// Number of nights used by the estimates (at least one).
  int get hotelNights => tripNights > 0 ? tripNights : 1;

  /// Night count between the selected departure and return dates.
  int get tripNights {
    final departure = departureDate;
    final arrival = returnDate;
    if (departure == null || arrival == null) return 0;
    final nights = arrival.difference(departure).inDays;
    return nights > 0 ? nights : 0;
  }

  /// Flights estimate for 2 passengers.
  int get flightEstimate => flightPricePerPassenger * 2;

  /// Hotel estimate for the selected number of nights.
  int get hotelEstimate => hotelPricePerNight * hotelNights;

  /// Sum of the selected activities' prices.
  int get activitiesEstimate {
    var total = 0;
    for (final title in selectedActivities) {
      total += activityPrice(title);
    }
    return total;
  }

  /// Sum of the selected add-ons' prices.
  int get addOnsEstimate {
    var total = 0;
    for (final title in selectedAddOns) {
      total += addOnPrice(title);
    }
    return total;
  }

  /// Total estimate shown in the bottom bar and the review breakdown.
  int getTotalEstimate() =>
      flightEstimate + hotelEstimate + activitiesEstimate + addOnsEstimate;

  // ───────────────────────────────────────────────────────────────────────────
  // Presentation helpers (pure mapping, no widget logic)
  // ───────────────────────────────────────────────────────────────────────────

  static const List<String> _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Formats [amount] as a `$`-prefixed string with thousand separators.
  static String formatPrice(int? amount) {
    final digits = (amount ?? 0).toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      buffer.write(digits[i]);
      if (remaining > 1 && remaining % 3 == 1) buffer.write(',');
    }
    return '\$$buffer';
  }

  /// Label of the selected destination card.
  String get selectedDestinationLabel {
    if (selectedDestination.isEmpty) return '';
    if (selectedCountry.isEmpty || selectedCountry == selectedDestination) {
      return selectedDestination;
    }
    return '$selectedDestination, $selectedCountry';
  }

  /// Calendar label of the itinerary day at [index] (0-based).
  String dayDateLabel(int index) {
    final start = departureDate;
    if (start == null) return '';
    final date = start.add(Duration(days: index));
    return '${_monthNames[date.month - 1]} ${date.day}, ${date.year}';
  }

  /// Title of the itinerary day at [index] (0-based).
  String itineraryDayTitle(int index) {
    final total = itinerary.length;
    if (total <= 1 || index == 0) return 'Arrival';
    if (index == total - 1) return 'Departure';
    return 'Explore';
  }

  @override
  List<Object?> get props => [
    status,
    currentStep,
    errorMessage,
    templateData,
    destinationCountryId,
    selectedCountryId,
    selectedCountry,
    selectedDestination,
    selectedDestinationCountry,
    departureDate,
    returnDate,
    isFlexibleDates,
    selectedHotelCategory,
    selectedHotelLevel,
    selectedFlightClass,
    selectedTransportType,
    selectedActivityTab,
    selectedActivities,
    selectedAddOns,
    itinerary,
    isRequestingBooking,
    isBookingSuccess,
  ];
}
