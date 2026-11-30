// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/usecase/bx_create_custom_trip_usecase.dart
// Architecture: Domain Layer - Bx Create Custom Trip UseCase
// Purpose: Defines the custom trip creation use case

import 'package:tayara/domain/model/request/bx_create_custom_trip_request.dart';
import 'package:tayara/domain/model/response/bx_create_custom_trip_response.dart';
import 'package:tayara/domain/repositories/bx_create_custom_trip_repositories.dart';

/// Use case that creates a custom trip template with the provided request.
///
/// It invokes the repository with the create request and returns a
/// [BxCreateCustomTripResponse] indicating success or failure.
class BxCreateCustomTripUsecase {
  final BxCreateCustomTripRepositories repositories;

  /// Creates a [BxCreateCustomTripUsecase] with the necessary [repositories].
  BxCreateCustomTripUsecase(this.repositories);

  /// Creates a custom trip with the provided [request].
  ///
  /// Returns the server's creation response.
  Future<BxCreateCustomTripResponse> execute(
    BxCreateCustomTripRequest request,
  ) {
    return repositories.createCustomTrip(request);
  }
}
