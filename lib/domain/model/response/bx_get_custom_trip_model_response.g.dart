// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bx_get_custom_trip_model_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BxGetCustomTripModelResponse _$BxGetCustomTripModelResponseFromJson(
  Map<String, dynamic> json,
) => BxGetCustomTripModelResponse(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : BxCustomTripModelData.fromJson(json['data'] as Map<String, dynamic>),
  msg: json['msg'] as String,
);

Map<String, dynamic> _$BxGetCustomTripModelResponseToJson(
  BxGetCustomTripModelResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
  'msg': instance.msg,
};

BxCustomTripModelData _$BxCustomTripModelDataFromJson(
  Map<String, dynamic> json,
) => BxCustomTripModelData(
  id: (json['id'] as num?)?.toInt(),
  agentId: (json['agentId'] as num?)?.toInt(),
  name: json['name'] as String?,
  durationMinDays: (json['durationMinDays'] as num?)?.toInt(),
  durationMaxDays: (json['durationMaxDays'] as num?)?.toInt(),
  transportTypes: json['transportTypes'] == null
      ? null
      : BxCustomTripTransportTypes.fromJson(
          json['transportTypes'] as Map<String, dynamic>,
        ),
  hotelLevels: json['hotelLevels'] == null
      ? null
      : BxCustomTripHotelLevels.fromJson(
          json['hotelLevels'] as Map<String, dynamic>,
        ),
  activities: json['activities'] == null
      ? null
      : BxCustomTripActivities.fromJson(
          json['activities'] as Map<String, dynamic>,
        ),
  addOns: (json['addOns'] as List<dynamic>?)
      ?.map((e) => BxCustomTripAddOn.fromJson(e as Map<String, dynamic>))
      .toList(),
  popularDestinations: (json['popularDestinations'] as List<dynamic>?)
      ?.map(
        (e) =>
            BxCustomTripPopularDestination.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  countries: (json['countries'] as List<dynamic>?)
      ?.map((e) => BxCustomTripCountry.fromJson(e as Map<String, dynamic>))
      .toList(),
  requirements: (json['requirements'] as List<dynamic>?)
      ?.map((e) => BxCustomTripRequirement.fromJson(e as Map<String, dynamic>))
      .toList(),
  visaAddonsEnabled: json['visaAddonsEnabled'] as bool?,
  pricingLogicHidden: json['pricingLogicHidden'] as bool?,
  isActive: json['isActive'] as bool?,
  createdAt: json['CreatedAt'] as String?,
  updatedAt: json['UpdatedAt'] as String?,
);

Map<String, dynamic> _$BxCustomTripModelDataToJson(
  BxCustomTripModelData instance,
) => <String, dynamic>{
  'id': instance.id,
  'agentId': instance.agentId,
  'name': instance.name,
  'durationMinDays': instance.durationMinDays,
  'durationMaxDays': instance.durationMaxDays,
  'transportTypes': instance.transportTypes,
  'hotelLevels': instance.hotelLevels,
  'activities': instance.activities,
  'addOns': instance.addOns,
  'popularDestinations': instance.popularDestinations,
  'countries': instance.countries,
  'requirements': instance.requirements,
  'visaAddonsEnabled': instance.visaAddonsEnabled,
  'pricingLogicHidden': instance.pricingLogicHidden,
  'isActive': instance.isActive,
  'CreatedAt': instance.createdAt,
  'UpdatedAt': instance.updatedAt,
};

BxCustomTripTransportTypes _$BxCustomTripTransportTypesFromJson(
  Map<String, dynamic> json,
) => BxCustomTripTransportTypes(
  options: (json['options'] as List<dynamic>?)
      ?.map(
        (e) => BxCustomTripTransportOption.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$BxCustomTripTransportTypesToJson(
  BxCustomTripTransportTypes instance,
) => <String, dynamic>{'options': instance.options};

BxCustomTripTransportOption _$BxCustomTripTransportOptionFromJson(
  Map<String, dynamic> json,
) => BxCustomTripTransportOption(
  type: json['type'] as String?,
  label: json['label'] as String?,
  price: (json['price'] as num?)?.toInt(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$BxCustomTripTransportOptionToJson(
  BxCustomTripTransportOption instance,
) => <String, dynamic>{
  'type': instance.type,
  'label': instance.label,
  'price': instance.price,
  'description': instance.description,
};

BxCustomTripHotelLevels _$BxCustomTripHotelLevelsFromJson(
  Map<String, dynamic> json,
) => BxCustomTripHotelLevels(
  levels: (json['levels'] as List<dynamic>?)
      ?.map((e) => BxCustomTripHotelLevel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BxCustomTripHotelLevelsToJson(
  BxCustomTripHotelLevels instance,
) => <String, dynamic>{'levels': instance.levels};

BxCustomTripHotelLevel _$BxCustomTripHotelLevelFromJson(
  Map<String, dynamic> json,
) => BxCustomTripHotelLevel(
  level: (json['level'] as num?)?.toInt(),
  label: json['label'] as String?,
  pricePerNight: (json['pricePerNight'] as num?)?.toInt(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$BxCustomTripHotelLevelToJson(
  BxCustomTripHotelLevel instance,
) => <String, dynamic>{
  'level': instance.level,
  'label': instance.label,
  'pricePerNight': instance.pricePerNight,
  'description': instance.description,
};

BxCustomTripActivities _$BxCustomTripActivitiesFromJson(
  Map<String, dynamic> json,
) => BxCustomTripActivities(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => BxCustomTripActivityItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$BxCustomTripActivitiesToJson(
  BxCustomTripActivities instance,
) => <String, dynamic>{'items': instance.items};

BxCustomTripActivityItem _$BxCustomTripActivityItemFromJson(
  Map<String, dynamic> json,
) => BxCustomTripActivityItem(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  subtitle: json['subtitle'] as String?,
  duration: json['duration'] as String?,
  price: (json['price'] as num?)?.toInt(),
  image: json['image'] as String?,
  category: json['category'] as String?,
);

Map<String, dynamic> _$BxCustomTripActivityItemToJson(
  BxCustomTripActivityItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'duration': instance.duration,
  'price': instance.price,
  'image': instance.image,
  'category': instance.category,
};

BxCustomTripAddOn _$BxCustomTripAddOnFromJson(Map<String, dynamic> json) =>
    BxCustomTripAddOn(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      price: (json['price'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BxCustomTripAddOnToJson(BxCustomTripAddOn instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'price': instance.price,
    };

BxCustomTripPopularDestination _$BxCustomTripPopularDestinationFromJson(
  Map<String, dynamic> json,
) => BxCustomTripPopularDestination(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  country: json['country'] as String?,
  image: json['image'] as String?,
);

Map<String, dynamic> _$BxCustomTripPopularDestinationToJson(
  BxCustomTripPopularDestination instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'country': instance.country,
  'image': instance.image,
};

BxCustomTripCountry _$BxCustomTripCountryFromJson(Map<String, dynamic> json) =>
    BxCustomTripCountry(
      id: (json['id'] as num?)?.toInt(),
      code: json['code'] as String?,
      nameEn: json['nameEn'] as String?,
      nameAr: json['nameAr'] as String?,
      image: json['image'] as String?,
      requiresVisaFromUae: json['requiresVisaFromUAE'] as bool?,
    );

Map<String, dynamic> _$BxCustomTripCountryToJson(
  BxCustomTripCountry instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'nameEn': instance.nameEn,
  'nameAr': instance.nameAr,
  'image': instance.image,
  'requiresVisaFromUAE': instance.requiresVisaFromUae,
};

BxCustomTripRequirement _$BxCustomTripRequirementFromJson(
  Map<String, dynamic> json,
) => BxCustomTripRequirement(
  id: (json['id'] as num?)?.toInt(),
  templateId: (json['templateId'] as num?)?.toInt(),
  countryId: (json['countryId'] as num?)?.toInt(),
  documentTypeId: (json['documentTypeId'] as num?)?.toInt(),
  travelerField: json['travelerField'] as String?,
  isRequired: json['isRequired'] as bool?,
  phase: json['phase'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$BxCustomTripRequirementToJson(
  BxCustomTripRequirement instance,
) => <String, dynamic>{
  'id': instance.id,
  'templateId': instance.templateId,
  'countryId': instance.countryId,
  'documentTypeId': instance.documentTypeId,
  'travelerField': instance.travelerField,
  'isRequired': instance.isRequired,
  'phase': instance.phase,
  'notes': instance.notes,
};
