// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/model/request/bx_create_custom_trip_request.dart
// Architecture: Domain Layer - Request Model
// Purpose: Model for creating a custom trip template/booking

import 'package:json_annotation/json_annotation.dart';

part 'bx_create_custom_trip_request.g.dart';

@JsonSerializable()
class BxCreateCustomTripRequest {
  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'destinationCountryIDs')
  final List<int> destinationCountryIds;

  @JsonKey(name: 'durationMinDays')
  final int durationMinDays;

  @JsonKey(name: 'durationMaxDays')
  final int durationMaxDays;

  // Maps to: selectedFlightClass & other transport details
  @JsonKey(name: 'transportTypes')
  final Map<String, dynamic> transportTypes;

  // Maps to: selectedHotelCategory
  @JsonKey(name: 'hotelLevels')
  final Map<String, dynamic> hotelLevels;

  // Maps to: selectedActivities, selectedAddOns, and itinerary plan
  @JsonKey(name: 'activities')
  final Map<String, dynamic> activities;

  // Maps to: Documents Required toggle (always true in our UI based on design)
  @JsonKey(name: 'visaAddonsEnabled')
  final bool visaAddonsEnabled;

  // True because we only show "Total Estimate" and not the line-by-line pricing logic
  @JsonKey(name: 'pricingLogicHidden')
  final bool pricingLogicHidden;

  @JsonKey(name: 'isActive')
  final bool isActive;

  BxCreateCustomTripRequest({
    required this.name,
    required this.destinationCountryIds,
    required this.durationMinDays,
    required this.durationMaxDays,
    required this.transportTypes,
    required this.hotelLevels,
    required this.activities,
    required this.visaAddonsEnabled,
    required this.pricingLogicHidden,
    required this.isActive,
  });

  factory BxCreateCustomTripRequest.fromJson(Map<String, dynamic> json) =>
      _$BxCreateCustomTripRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BxCreateCustomTripRequestToJson(this);
}
