// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/model/request/bx_get_custom_trip_model_request.dart
// Architecture: Domain Layer - Request Model
// Purpose: Model for fetching a custom trip template by destination country

import 'package:json_annotation/json_annotation.dart';

part 'bx_get_custom_trip_model_request.g.dart';

@JsonSerializable()
class BxGetCustomTripModelRequest {
  @JsonKey(name: 'destinationCountryId')
  final int destinationCountryId;

  BxGetCustomTripModelRequest({required this.destinationCountryId});

  factory BxGetCustomTripModelRequest.fromJson(Map<String, dynamic> json) =>
      _$BxGetCustomTripModelRequestFromJson(json);

  Map<String, dynamic> toJson() => _$BxGetCustomTripModelRequestToJson(this);
}
