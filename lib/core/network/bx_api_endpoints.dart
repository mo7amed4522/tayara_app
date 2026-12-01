// Copyright (c) 2026 Tayara. All rights reserved.
//
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Centralised definition of the application's base URL and all REST API
/// endpoint paths.
///
/// All endpoints are relative to the base URL defined in [BxAppConfig].
/// The classes are non-instantiable and designed to be used statically
/// throughout the application, avoiding hard-coded URL strings.
///
/// Endpoint paths live in the `.env` asset (see [BxApiEndpoints]). Each
/// path may contain the literal placeholder `{version}`, which is replaced
/// with `APP_VERSION` from `.env` at read time. `flutter_dotenv` does not
/// expand `${...}`, so `{version}` is used instead.
///
/// File: lib/core/network/bx_api_endpoints.dart
/// Architecture: Core Layer - Bx API Endpoints
/// Purpose: Define the API endpoints for the application
class BxAppConfig {
  BxAppConfig._();

  /// Reads a required, non-empty env value or throws [StateError].
  static String _required(String key) {
    final value = dotenv.env[key]?.trim();
    if (value == null || value.isEmpty) {
      throw StateError('Missing $key in the local .env file.');
    }
    return value;
  }

  /// The backend API origin loaded from the local `.env` asset.
  ///
  /// This is public application configuration, not a secret. Do not store
  /// backend credentials or private keys in `.env`.
  static String get baseUrl {
    final value = _required('API_BASE_URL');

    final uri = Uri.tryParse(value);
    if (uri == null ||
        !uri.hasAuthority ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      throw FormatException('API_BASE_URL must be an absolute HTTP(S) URL.');
    }

    return value.endsWith('/') ? value.substring(0, value.length - 1) : value;
  }

  /// API version segment (e.g. `v1`) loaded from `.env` as `APP_VERSION`.
  ///
  /// Substituted into every endpoint path that contains `{version}`.
  static String get apiVersion => _required('APP_VERSION');
}

/// Provides static getters for every API endpoint used by the application.
///
/// All paths are relative to [BxAppConfig.baseUrl]. Endpoint strings are
/// sourced from the `.env` asset so a path change is one edit, not a code
/// change. The `{version}` placeholder is expanded with
/// [BxAppConfig.apiVersion] on every access, so bumping `APP_VERSION`
/// in `.env` rolls the whole client to the new API version.
///
/// This class cannot be instantiated.
class BxApiEndpoints {
  BxApiEndpoints._();

  /// Placeholder token used inside `.env` endpoint paths.
  static const String _versionToken = '{version}';

  /// Convenience getter that returns the same value as [BxAppConfig.baseUrl].
  static String get baseUrl => BxAppConfig.baseUrl;

  /// Loads an endpoint path from `.env` and substitutes `{version}`.
  ///
  /// Throws [StateError] if the key is missing/empty. Throws
  /// [FormatException] if the path does not start with `/`, which would
  /// silently break URL joining with [baseUrl].
  static String _path(String key) {
    final raw = dotenv.env[key]?.trim();
    if (raw == null || raw.isEmpty) {
      throw StateError('Missing $key in the local .env file.');
    }
    if (!raw.startsWith('/')) {
      throw FormatException('$key must be a path starting with "/".');
    }
    return raw.replaceAll(_versionToken, BxAppConfig.apiVersion);
  }

  // ---- Auth ----

  /// Login url endpoint
  /// [POST] endpoint for user login.
  static String get loginUrl => _path('API_LOGIN_PATH');

  /// Login customer url endpoint
  /// [POST] endpoint for customer login.
  static String get loginCustomerUrl => _path('API_LOGIN_CUSTOMER_PATH');

  // ---- Push ----

  /// Upsert push notification token url endpoint
  /// [POST] endpoint for upsert push notification token.
  static String get upsertPushToken => _path('API_UPSERT_PUSH_TOKEN_PATH');

  // ---- User profile ----

  /// Get user data url endpoint
  /// [GET] endpoint for customer data.
  static String get getUserData => _path('API_USER_PROFILE_GET_PATH');

  /// Update user data url endpoint
  /// [PUT] endpoint for update customer data.
  static String get updateUserProfileUrl =>
      _path('API_USER_PROFILE_UPDATE_PATH');

  /// Delete user data url endpoint
  /// [DELETE] endpoint for delete customer data.
  static String get deleteUserAccountUrl =>
      _path('API_USER_PROFILE_DELETE_PATH');

  // ---- Customer / Home ----

  /// Home ads url endpoint
  /// [GET] endpoint for fetching home ads.
  static String get homeAdsUrl => _path('API_HOME_ADS_PATH');

  /// Home destinations url endpoint
  /// [GET] endpoint for fetching home destinations.
  static String get homeDestinationsUrl => _path('API_HOME_DESTINATIONS_PATH');

  /// Home explore trips url endpoint
  /// [GET] endpoint for fetching home explore trips.
  static String get homeExploreTripsUrl => _path('API_HOME_EXPLORE_TRIPS_PATH');

  /// Home get top deals url endpoint
  /// [GET] endpoint for fetching home get top deals.
  static String get homeTopDealsUrl => _path('API_HOME_TOP_DEALS_PATH');

  /// Home get top agents url endpoint
  /// [GET] endpoint for fetching home get top agents.
  static String get homeTopAgentsUrl => _path('API_HOME_TOP_AGENTS_PATH');

  /// Home search url endpoint
  /// [GET] endpoint for fetching home search results.
  static String get homeSearchUrl => _path('API_HOME_SEARCH_PATH');

  /// Home recommendation url endpoint
  /// [GET] endpoint for fetching home recommendation results.
  static String get homeRecommendationUrl =>
      _path('API_HOME_RECOMMENDATIONS_PATH');

  /// Home custom search url endpoint
  /// [GET] endpoint for fetching custom search results.
  static String get customSearchUrl => _path('API_CUSTOM_SEARCH_PATH');

  // ---- Agent / Explore ----

  /// Agent profile detail url endpoint
  /// [GET] endpoint for fetching agent profile detail results.
  static String get agentProfileUrl => _path('API_AGENT_PROFILE_PATH');

  /// Explore topic url endpoint
  /// [GET] endpoint for fetching explore topic results.
  static String get exploreTopic => _path('API_EXPLORE_TOPICS_PATH');

  // ---- Catalog ----

  /// Package details url endpoint
  /// [GET] endpoint for fetching package details results.
  static String get packageDetail => _path('API_PACKAGE_DETAIL_PATH');

  // ---- Booking ----

  /// Get my booking url endpoint
  /// [GET] endpoint for fetching my booking details results.
  static String get myBookingsUrl => _path('API_MY_BOOKINGS_PATH');

  // ---- Custom trip ----

  /// Create custom trip url endpoint
  /// [POST] endpoint for creating a custom trip from a template.
  static String get createCustomTripUrl => _path('API_CREATE_CUSTOM_TRIP_PATH');

  /// Get custom trip model data url endpoint
  /// [GET] endpoint for fetching custom trip model data results.
  static String get getCustomTripModelUrl =>
      _path('API_CUSTOM_TRIP_TEMPLATE_LIST_PATH');
}
