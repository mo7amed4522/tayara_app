// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/model/response/bx_create_custom_trip_response.dart
// Architecture: Domain Layer - Response Model
// Purpose: Model for the custom trip creation response

import 'package:json_annotation/json_annotation.dart';

part 'bx_create_custom_trip_response.g.dart';

@JsonSerializable()
class BxCreateCustomTripResponse {
  @JsonKey(name: 'code')
  final int code;

  @JsonKey(name: 'data')
  final BxCustomTripTemplateData? data;

  @JsonKey(name: 'msg')
  final String msg;

  BxCreateCustomTripResponse({
    required this.code,
    this.data,
    required this.msg,
  });

  factory BxCreateCustomTripResponse.fromJson(Map<String, dynamic> json) =>
      _$BxCreateCustomTripResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BxCreateCustomTripResponseToJson(this);
}

@JsonSerializable()
class BxCustomTripTemplateData {
  @JsonKey(name: 'id')
  final int id;

  @JsonKey(name: 'name')
  final String name;

  @JsonKey(name: 'agentID')
  final int agentId;

  @JsonKey(name: 'isActive')
  final bool isActive;

  @JsonKey(name: 'createdAt')
  final String? createdAt;

  BxCustomTripTemplateData({
    required this.id,
    required this.name,
    required this.agentId,
    required this.isActive,
    this.createdAt,
  });

  factory BxCustomTripTemplateData.fromJson(Map<String, dynamic> json) =>
      _$BxCustomTripTemplateDataFromJson(json);

  Map<String, dynamic> toJson() => _$BxCustomTripTemplateDataToJson(this);
}
