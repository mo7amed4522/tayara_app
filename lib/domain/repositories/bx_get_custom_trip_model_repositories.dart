// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/repositories/bx_get_custom_trip_model_repositories.dart
// Architecture: Domain Layer - Bx Get Custom Trip Model Repository
// Purpose: Define the custom trip model fetch repository

import 'package:tayara/domain/model/request/bx_get_custom_trip_model_request.dart';
import 'package:tayara/domain/model/response/bx_get_custom_trip_model_response.dart';

/// Repository interface for fetching a custom trip model by destination country.
///
/// Implementations call the remote custom trip endpoint using the
/// destination country ID and return the outcome.
abstract class BxGetCustomTripModelRepositories {
  /// Fetches the custom trip model with the provided [request].
  ///
  /// Returns a [BxGetCustomTripModelResponse] indicating success or failure.
  Future<BxGetCustomTripModelResponse> fetchCustomTripModel(
    BxGetCustomTripModelRequest request,
  );
}
