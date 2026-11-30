// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/domain/usecase/bx_get_custom_trip_model_usecase.dart
// Architecture: Domain Layer - Bx Get Custom Trip Model UseCase
// Purpose: Defines the custom trip model fetch use case

import 'package:tayara/domain/model/request/bx_get_custom_trip_model_request.dart';
import 'package:tayara/domain/model/response/bx_get_custom_trip_model_response.dart';
import 'package:tayara/domain/repositories/bx_get_custom_trip_model_repositories.dart';

/// Use case that fetches the custom trip model with the provided request.
///
/// It invokes the repository with the fetch request and returns a
/// [BxGetCustomTripModelResponse] indicating success or failure.
class BxGetCustomTripModelUsecase {
  final BxGetCustomTripModelRepositories repositories;

  /// Creates a [BxGetCustomTripModelUsecase] with the necessary [repositories].
  BxGetCustomTripModelUsecase(this.repositories);

  /// Fetches the custom trip model with the provided [request].
  ///
  /// Returns the server's fetch response.
  Future<BxGetCustomTripModelResponse> execute(
    BxGetCustomTripModelRequest request,
  ) {
    return repositories.fetchCustomTripModel(request);
  }
}
