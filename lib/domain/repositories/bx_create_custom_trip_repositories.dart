// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/repositories/bx_create_custom_trip_repositories.dart
// Architecture: Domain Layer - Bx Create Custom Trip Repository
// Purpose: Define the custom trip creation repository

import 'package:tayara/domain/model/request/bx_create_custom_trip_request.dart';
import 'package:tayara/domain/model/response/bx_create_custom_trip_response.dart';

/// Repository interface for creating custom trip templates.
///
/// Implementations call the remote custom trip endpoint using the user's
/// credentials and return the outcome.
abstract class BxCreateCustomTripRepositories {
  /// Creates a custom trip template with the provided [request].
  ///
  /// Returns a [BxCreateCustomTripResponse] indicating success or failure.
  Future<BxCreateCustomTripResponse> createCustomTrip(
    BxCreateCustomTripRequest request,
  );
}
