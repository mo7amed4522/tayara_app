// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bx_create_custom_trip_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BxCreateCustomTripRequest _$BxCreateCustomTripRequestFromJson(
  Map<String, dynamic> json,
) => BxCreateCustomTripRequest(
  name: json['name'] as String,
  destinationCountryIds: (json['destinationCountryIDs'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  durationMinDays: (json['durationMinDays'] as num).toInt(),
  durationMaxDays: (json['durationMaxDays'] as num).toInt(),
  transportTypes: json['transportTypes'] as Map<String, dynamic>,
  hotelLevels: json['hotelLevels'] as Map<String, dynamic>,
  activities: json['activities'] as Map<String, dynamic>,
  visaAddonsEnabled: json['visaAddonsEnabled'] as bool,
  pricingLogicHidden: json['pricingLogicHidden'] as bool,
  isActive: json['isActive'] as bool,
);

Map<String, dynamic> _$BxCreateCustomTripRequestToJson(
  BxCreateCustomTripRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'destinationCountryIDs': instance.destinationCountryIds,
  'durationMinDays': instance.durationMinDays,
  'durationMaxDays': instance.durationMaxDays,
  'transportTypes': instance.transportTypes,
  'hotelLevels': instance.hotelLevels,
  'activities': instance.activities,
  'visaAddonsEnabled': instance.visaAddonsEnabled,
  'pricingLogicHidden': instance.pricingLogicHidden,
  'isActive': instance.isActive,
};
