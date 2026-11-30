// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/model/response/bx_get_custom_trip_model_response.dart
// Architecture: Domain Layer - Response Model
// Purpose: Model for the custom trip template response with enhanced dynamic data

import 'package:json_annotation/json_annotation.dart';

part 'bx_get_custom_trip_model_response.g.dart';

@JsonSerializable()
class BxGetCustomTripModelResponse {
  @JsonKey(name: 'code')
  final int code;

  @JsonKey(name: 'data')
  final BxCustomTripModelData? data;

  @JsonKey(name: 'msg')
  final String msg;

  BxGetCustomTripModelResponse({
    required this.code,
    this.data,
    required this.msg,
  });

  factory BxGetCustomTripModelResponse.fromJson(Map<String, dynamic> json) =>
      _$BxGetCustomTripModelResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BxGetCustomTripModelResponseToJson(this);
}

@JsonSerializable()
class BxCustomTripModelData {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'agentId')
  final int? agentId;

  @JsonKey(name: 'name')
  final String? name;

  @JsonKey(name: 'durationMinDays')
  final int? durationMinDays;

  @JsonKey(name: 'durationMaxDays')
  final int? durationMaxDays;

  @JsonKey(name: 'transportTypes')
  final BxCustomTripTransportTypes? transportTypes;

  @JsonKey(name: 'hotelLevels')
  final BxCustomTripHotelLevels? hotelLevels;

  @JsonKey(name: 'activities')
  final BxCustomTripActivities? activities;

  @JsonKey(name: 'addOns')
  final List<BxCustomTripAddOn>? addOns;

  @JsonKey(name: 'popularDestinations')
  final List<BxCustomTripPopularDestination>? popularDestinations;

  @JsonKey(name: 'countries')
  final List<BxCustomTripCountry>? countries;

  @JsonKey(name: 'requirements')
  final List<BxCustomTripRequirement>? requirements;

  @JsonKey(name: 'visaAddonsEnabled')
  final bool? visaAddonsEnabled;

  @JsonKey(name: 'pricingLogicHidden')
  final bool? pricingLogicHidden;

  @JsonKey(name: 'isActive')
  final bool? isActive;

  @JsonKey(name: 'CreatedAt')
  final String? createdAt;

  @JsonKey(name: 'UpdatedAt')
  final String? updatedAt;

  BxCustomTripModelData({
    this.id,
    this.agentId,
    this.name,
    this.durationMinDays,
    this.durationMaxDays,
    this.transportTypes,
    this.hotelLevels,
    this.activities,
    this.addOns,
    this.popularDestinations,
    this.countries,
    this.requirements,
    this.visaAddonsEnabled,
    this.pricingLogicHidden,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory BxCustomTripModelData.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripModelDataFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripModelDataToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Transport Types
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripTransportTypes {
  @JsonKey(name: 'options')
  final List<BxCustomTripTransportOption>? options;

  BxCustomTripTransportTypes({this.options});

  factory BxCustomTripTransportTypes.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripTransportTypesFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripTransportTypesToJson(this);
}

@JsonSerializable()
class BxCustomTripTransportOption {
  @JsonKey(name: 'type')
  final String? type;

  @JsonKey(name: 'label')
  final String? label;

  @JsonKey(name: 'price')
  final int? price;

  @JsonKey(name: 'description')
  final String? description;

  BxCustomTripTransportOption({
    this.type,
    this.label,
    this.price,
    this.description,
  });

  factory BxCustomTripTransportOption.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripTransportOptionFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripTransportOptionToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Hotel Levels
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripHotelLevels {
  @JsonKey(name: 'levels')
  final List<BxCustomTripHotelLevel>? levels;

  BxCustomTripHotelLevels({this.levels});

  factory BxCustomTripHotelLevels.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripHotelLevelsFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripHotelLevelsToJson(this);
}

@JsonSerializable()
class BxCustomTripHotelLevel {
  @JsonKey(name: 'level')
  final int? level;

  @JsonKey(name: 'label')
  final String? label;

  @JsonKey(name: 'pricePerNight')
  final int? pricePerNight;

  @JsonKey(name: 'description')
  final String? description;

  BxCustomTripHotelLevel({
    this.level,
    this.label,
    this.pricePerNight,
    this.description,
  });

  factory BxCustomTripHotelLevel.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripHotelLevelFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripHotelLevelToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Activities
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripActivities {
  @JsonKey(name: 'items')
  final List<BxCustomTripActivityItem>? items;

  BxCustomTripActivities({this.items});

  factory BxCustomTripActivities.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripActivitiesFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripActivitiesToJson(this);
}

@JsonSerializable()
class BxCustomTripActivityItem {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'title')
  final String? title;

  @JsonKey(name: 'subtitle')
  final String? subtitle;

  @JsonKey(name: 'duration')
  final String? duration;

  @JsonKey(name: 'price')
  final int? price;

  @JsonKey(name: 'image')
  final String? image;

  @JsonKey(name: 'category')
  final String? category;

  BxCustomTripActivityItem({
    this.id,
    this.title,
    this.subtitle,
    this.duration,
    this.price,
    this.image,
    this.category,
  });

  factory BxCustomTripActivityItem.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripActivityItemFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripActivityItemToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Add-ons
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripAddOn {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'title')
  final String? title;

  @JsonKey(name: 'subtitle')
  final String? subtitle;

  @JsonKey(name: 'price')
  final int? price;

  BxCustomTripAddOn({this.id, this.title, this.subtitle, this.price});

  factory BxCustomTripAddOn.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripAddOnFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripAddOnToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Popular Destinations
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripPopularDestination {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'title')
  final String? title;

  @JsonKey(name: 'country')
  final String? country;

  @JsonKey(name: 'image')
  final String? image;

  BxCustomTripPopularDestination({
    this.id,
    this.title,
    this.country,
    this.image,
  });

  factory BxCustomTripPopularDestination.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripPopularDestinationFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripPopularDestinationToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Countries
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripCountry {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'code')
  final String? code;

  @JsonKey(name: 'nameEn')
  final String? nameEn;

  @JsonKey(name: 'nameAr')
  final String? nameAr;

  @JsonKey(name: 'image')
  final String? image;

  @JsonKey(name: 'requiresVisaFromUAE')
  final bool? requiresVisaFromUae;

  BxCustomTripCountry({
    this.id,
    this.code,
    this.nameEn,
    this.nameAr,
    this.image,
    this.requiresVisaFromUae,
  });

  factory BxCustomTripCountry.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripCountryFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripCountryToJson(this);
}

// ─────────────────────────────────────────────────────────────────────────────
// Requirements
// ─────────────────────────────────────────────────────────────────────────────

@JsonSerializable()
class BxCustomTripRequirement {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'templateId')
  final int? templateId;

  @JsonKey(name: 'countryId')
  final int? countryId;

  @JsonKey(name: 'documentTypeId')
  final int? documentTypeId;

  @JsonKey(name: 'travelerField')
  final String? travelerField;

  @JsonKey(name: 'isRequired')
  final bool? isRequired;

  @JsonKey(name: 'phase')
  final String? phase;

  @JsonKey(name: 'notes')
  final String? notes;

  BxCustomTripRequirement({
    this.id,
    this.templateId,
    this.countryId,
    this.documentTypeId,
    this.travelerField,
    this.isRequired,
    this.phase,
    this.notes,
  });

  factory BxCustomTripRequirement.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripRequirementFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripRequirementToJson(this);
}
