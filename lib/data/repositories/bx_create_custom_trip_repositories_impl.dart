/// Concrete implementation of [BxCreateCustomTripRepositories] that creates
/// custom trip templates through the remote data source.
///
/// Unlike some other repositories, this implementation handles
/// [BxNetworkException] explicitly by converting it into a
/// [BxCreateCustomTripResponse] with an error status, rather than letting
/// the exception propagate. This ensures that callers always receive a
/// response object, even when the network call fails.
///
library;

// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/data/repositories/bx_create_custom_trip_repositories_impl.dart
// Architecture: Data Layer - Bx Create Custom Trip Repository Implementation
// Purpose: Provides concrete implementation of the custom trip interface using remote data source

import 'package:tayara/core/network/interceptors/bx_network_exception.dart';
import 'package:tayara/data/data_source/remote/bx_system_remote_data_source.dart';
import 'package:tayara/domain/model/request/bx_create_custom_trip_request.dart';
import 'package:tayara/domain/model/response/bx_create_custom_trip_response.dart';
import 'package:tayara/domain/repositories/bx_create_custom_trip_repositories.dart';

// ignore_for_file: prefer_initializing_formals

class BxCreateCustomTripRepositoriesImpl
    implements BxCreateCustomTripRepositories {
  final BxSystemRemoteDataSource _bxsystemRemoteDataSource;

  BxCreateCustomTripRepositoriesImpl({
    required BxSystemRemoteDataSource bxsystemRemoteDataSource,
  }) : _bxsystemRemoteDataSource = bxsystemRemoteDataSource;

  /// Creates a custom trip by calling the remote endpoint.
  ///
  /// On success a [BxCreateCustomTripResponse] is returned. If a
  /// [BxNetworkException] is caught, an error response with the
  /// corresponding status code and message is returned. Any other
  /// exception results in a generic 500 error response.
  @override
  Future<BxCreateCustomTripResponse> createCustomTrip(
    BxCreateCustomTripRequest request,
  ) async {
    try {
      final result = await _bxsystemRemoteDataSource.createCustomTrip(request);
      return result;
    } on BxNetworkException catch (e) {
      return BxCreateCustomTripResponse(
        code: e.statusCode,
        msg: e.message,
        data: null,
      );
    } catch (e) {
      return BxCreateCustomTripResponse(
        code: 500,
        msg: 'Failed to create custom trip. Please try again.',
        data: null,
      );
    }
  }
}
