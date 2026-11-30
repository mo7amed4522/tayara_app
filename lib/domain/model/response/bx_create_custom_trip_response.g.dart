// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bx_create_custom_trip_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BxCreateCustomTripResponse _$BxCreateCustomTripResponseFromJson(
  Map<String, dynamic> json,
) => BxCreateCustomTripResponse(
  code: (json['code'] as num).toInt(),
  data: json['data'] == null
      ? null
      : BxCustomTripTemplateData.fromJson(json['data'] as Map<String, dynamic>),
  msg: json['msg'] as String,
);

Map<String, dynamic> _$BxCreateCustomTripResponseToJson(
  BxCreateCustomTripResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'data': instance.data,
  'msg': instance.msg,
};

BxCustomTripTemplateData _$BxCustomTripTemplateDataFromJson(
  Map<String, dynamic> json,
) => BxCustomTripTemplateData(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  agentId: (json['agentID'] as num).toInt(),
  isActive: json['isActive'] as bool,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$BxCustomTripTemplateDataToJson(
  BxCustomTripTemplateData instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'agentID': instance.agentId,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt,
};
