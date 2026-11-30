/// Concrete implementation of [BxGetCustomTripModelRepositories] that fetches
/// the custom trip model through the remote data source.
///
/// Unlike some other repositories, this implementation handles
/// [BxNetworkException] explicitly by converting it into a
/// [BxGetCustomTripModelResponse] with an error status, rather than letting
/// the exception propagate. This ensures that callers always receive a
/// response object, even when the network call fails.
///
library;

// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/data/repositories/bx_get_custom_trip_model_repositories_impl.dart
// Architecture: Data Layer - Bx Get Custom Trip Model Repository Implementation
// Purpose: Provides concrete implementation of the custom trip model fetch interface using remote data source

import 'package:tayara/core/network/interceptors/bx_network_exception.dart';
import 'package:tayara/data/data_source/remote/bx_system_remote_data_source.dart';
import 'package:tayara/domain/model/request/bx_get_custom_trip_model_request.dart';
import 'package:tayara/domain/model/response/bx_get_custom_trip_model_response.dart';
import 'package:tayara/domain/repositories/bx_get_custom_trip_model_repositories.dart';

// ignore_for_file: prefer_initializing_formals

class BxGetCustomTripModelRepositoriesImpl
    implements BxGetCustomTripModelRepositories {
  final BxSystemRemoteDataSource _bxsystemRemoteDataSource;

  BxGetCustomTripModelRepositoriesImpl({
    required BxSystemRemoteDataSource bxsystemRemoteDataSource,
  }) : _bxsystemRemoteDataSource = bxsystemRemoteDataSource;

  /// Fetches the custom trip model by calling the remote endpoint.
  ///
  /// On success a [BxGetCustomTripModelResponse] is returned. If a
  /// [BxNetworkException] is caught, an error response with the
  /// corresponding status code and message is returned. Any other
  /// exception results in a generic 500 error response.
  @override
  Future<BxGetCustomTripModelResponse> fetchCustomTripModel(
    BxGetCustomTripModelRequest request,
  ) async {
    try {
      final result = await _bxsystemRemoteDataSource.fetchCustomTripModel(
        request,
      );
      return result;
    } on BxNetworkException catch (e) {
      return BxGetCustomTripModelResponse(
        code: e.statusCode,
        msg: e.message,
        data: null,
      );
    } catch (e) {
      return BxGetCustomTripModelResponse(
        code: 500,
        msg: 'Failed to fetch custom trip model. Please try again.',
        data: null,
      );
    }
  }
}
