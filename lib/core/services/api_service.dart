import 'dart:convert';
import 'dart:ui';
import 'package:http/http.dart' as http;
import '../auth/auth_error_keys.dart';
import '../config/env_config.dart';
import '../models/admin_gift_card.dart';
import '../models/admin_order.dart';
import '../models/promo_banner.dart';
import '../models/app_notification.dart';
import '../models/home_response.dart';
import '../models/app_setting.dart';
import '../models/monthly_store_export.dart';
import '../models/pricing_policy.dart';
import '../models/public_app_config.dart';
import '../models/service_availability.dart';
import '../models/support_ticket.dart';

class ApiService {
  String get baseUrl => EnvConfig.baseUrl;

  final http.Client _client;
  String? _authToken;
  VoidCallback? onUnauthorized;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  void setAuthToken(String token) {
    _authToken = token;
  }

  void clearAuthToken() {
    _authToken = null;
  }

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (_authToken != null) 'Authorization': 'Bearer $_authToken',
  };

  Future<PaginatedResponse<PromoBanner>> getPromos({
    int page = 1,
    String? status,
    int? countryId,
    String? city,
    int? restaurantId,
    bool? isActive,
  }) async {
    final params = <String, String>{
      'page': '$page',
      'status': ?status,
      if (countryId != null) 'country_id': '$countryId',
      if (city != null && city.trim().isNotEmpty) 'city': city.trim(),
      if (restaurantId != null) 'restaurant_id': '$restaurantId',
      if (isActive != null) 'is_active': '$isActive',
    };
    final response = await _client.get(
      Uri.parse('$baseUrl/api/admin/promos/').replace(queryParameters: params),
      headers: _headers,
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(response, fallbackMessage: 'Failed to load promos');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is List) {
      final items = decoded
          .map((e) => PromoBanner.fromJson(e as Map<String, dynamic>))
          .toList();
      return PaginatedResponse(count: items.length, results: items);
    }
    return PaginatedResponse.fromJson(
      decoded as Map<String, dynamic>,
      PromoBanner.fromJson,
    );
  }

  Future<PromoBanner> getPromo(int id) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/admin/promos/$id/'),
      headers: _headers,
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(response, fallbackMessage: 'Failed to load promo');
    }
    return PromoBanner.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  Future<PromoBanner> moderatePromo(
    int id, {
    required String action,
    int? priority,
    String? reason,
  }) async {
    if (!{'approve', 'reject', 'disable'}.contains(action)) {
      throw ArgumentError.value(action);
    }
    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/promos/$id/$action/'),
      headers: _headers,
      body: jsonEncode({'priority': ?priority, 'reason': ?reason}),
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(response, fallbackMessage: 'Failed to update promo');
    }
    return PromoBanner.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  Future<PublicAppConfig> getPublicConfig({
    required String currentVersion,
  }) async {
    final uri = Uri.parse(
      '$baseUrl/api/config/public',
    ).replace(queryParameters: {'current_version': currentVersion});
    final response = await _client.get(uri, headers: _headers);
    if (response.statusCode != 200) {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to load application configuration',
      );
    }
    return PublicAppConfig.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  Future<Map<String, String>> loginWithPassword({
    required String phone,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/auth/token/'),
      headers: _headers,
      body: jsonEncode({'phone': phone, 'password': password}),
    );
    if (response.statusCode != 200) {
      throw _apiException(response, fallbackMessage: 'Sign in failed');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return {
      'access': body['access'] as String,
      'refresh': body['refresh'] as String,
    };
  }

  Future<List<AppSetting>> getAppSettings() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/admin/app-settings/'),
      headers: _headers,
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(response, fallbackMessage: 'Failed to load settings');
    }
    final decoded = jsonDecode(response.body);
    final items = decoded is List
        ? decoded
        : (decoded as Map<String, dynamic>)['results'] as List? ?? const [];
    return items
        .map((item) => AppSetting.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }

  Future<AppSetting> updateAppSetting(String key, dynamic value) async {
    final encodedKey = Uri.encodeComponent(key);
    final response = await _client.patch(
      Uri.parse('$baseUrl/api/admin/app-settings/$encodedKey/'),
      headers: _headers,
      body: jsonEncode({'value': value}),
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to update setting',
      );
    }
    return AppSetting.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  Future<ServiceAvailability> getServiceAvailability() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/admin/service-availability/'),
      headers: _headers,
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to load service availability',
      );
    }
    return ServiceAvailability.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  Future<ServiceAvailability> updateServiceAvailability(
    Map<String, bool> changes,
  ) async {
    if (changes.isEmpty) {
      throw ArgumentError.value(changes, 'changes', 'Must not be empty');
    }
    final response = await _client.patch(
      Uri.parse('$baseUrl/api/admin/service-availability/'),
      headers: _headers,
      body: jsonEncode(changes),
    );
    if (response.statusCode == 401) _throwUnauthorized();
    if (response.statusCode != 200) {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to update service availability',
      );
    }
    return ServiceAvailability.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }

  Never _throwUnauthorized() {
    onUnauthorized?.call();
    throw const ApiException('Unauthorized', 401);
  }

  Map<String, dynamic> _otpPayload({
    required String phone,
    required String targetRole,
    String? code,
  }) {
    final payload = <String, dynamic>{
      'phone': phone,
      'target_role': targetRole,
    };
    if (code != null) payload['code'] = code;
    return payload;
  }

  Future<Map<String, dynamic>> requestOtp(
    String phone, {
    required String targetRole,
  }) async {
    final uri = Uri.parse('$baseUrl/api/auth/otp/request/');
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(_otpPayload(phone: phone, targetRole: targetRole)),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw _otpException(response, fallbackMessage: 'Failed to request OTP');
    }
  }

  Future<Map<String, String>> verifyOtp(
    String phone,
    String code, {
    required String targetRole,
  }) async {
    final uri = Uri.parse('$baseUrl/api/auth/otp/verify/');
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(
        _otpPayload(phone: phone, targetRole: targetRole, code: code),
      ),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return {
        'refresh': json['refresh'] as String,
        'access': json['access'] as String,
      };
    } else {
      throw _otpException(response, fallbackMessage: 'Invalid OTP');
    }
  }

  ApiException _otpException(
    http.Response response, {
    required String fallbackMessage,
  }) {
    final detail = _extractApiErrorDetail(response);
    final code = _extractApiErrorCode(response);
    if (_isOtpConflict(response.statusCode, detail)) {
      return ApiException(
        AuthErrorKeys.phoneAlreadyRegistered,
        response.statusCode,
      );
    }

    return ApiException(
      detail ?? fallbackMessage,
      response.statusCode,
      code: code,
    );
  }

  String? _extractApiErrorCode(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      return decoded is Map ? decoded['code'] as String? : null;
    } catch (_) {
      return null;
    }
  }

  String? _extractApiErrorDetail(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        return decoded.map((item) => item.toString()).join(', ');
      }

      if (decoded is! Map) return null;

      final body = Map<String, dynamic>.from(decoded);
      final detail = body['detail'] ?? body['message'] ?? body['error'];
      if (detail != null) return _stringifyApiError(detail);

      final fieldErrors = body.entries
          .where((entry) => entry.value != null)
          .map((entry) => '${entry.key}: ${_stringifyApiError(entry.value)}')
          .where((entry) => entry.trim().isNotEmpty)
          .join(', ');
      return fieldErrors.isEmpty ? null : fieldErrors;
    } catch (_) {
      return null;
    }
  }

  String _stringifyApiError(dynamic value) {
    if (value is List) {
      return value.map(_stringifyApiError).join(', ');
    }
    if (value is Map) {
      return value.entries
          .map((entry) => '${entry.key}: ${_stringifyApiError(entry.value)}')
          .join(', ');
    }
    return value.toString();
  }

  ApiException _apiException(
    http.Response response, {
    required String fallbackMessage,
  }) {
    final detail = _extractApiErrorDetail(response);
    final message = detail == null || detail.trim().isEmpty
        ? '$fallbackMessage (HTTP ${response.statusCode})'
        : detail;
    return ApiException(
      message,
      response.statusCode,
      fieldErrors: _extractApiFieldErrors(response),
      code: _extractApiErrorCode(response),
    );
  }

  Map<String, String> _extractApiFieldErrors(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map) return const {};
      final body = Map<String, dynamic>.from(decoded);
      if (body.containsKey('detail') ||
          body.containsKey('message') ||
          body.containsKey('error')) {
        return const {};
      }

      final errors = <String, String>{};

      void flatten(String key, dynamic value) {
        if (value == null) return;
        if (value is Map) {
          for (final entry in value.entries) {
            flatten('$key.${entry.key}', entry.value);
          }
          return;
        }
        errors[key] = _stringifyApiError(value);
      }

      for (final entry in body.entries) {
        flatten(entry.key, entry.value);
      }
      return errors;
    } catch (_) {
      return const {};
    }
  }

  bool _isOtpConflict(int statusCode, String? detail) {
    if (statusCode == 409) {
      return true;
    }

    final normalized = detail?.toLowerCase();
    if (normalized == null || normalized.isEmpty) {
      return false;
    }

    return normalized.contains('already registered') ||
        normalized.contains('already exists') ||
        normalized.contains('phone already') ||
        normalized.contains('phone number already') ||
        normalized.contains('account already') ||
        (normalized.contains('role') &&
            (normalized.contains('conflict') ||
                normalized.contains('mismatch') ||
                normalized.contains('registered')));
  }

  /// Create an approved driver account from the admin dashboard.
  Future<Map<String, dynamic>> createDriver(
    Map<String, dynamic> payload,
  ) async {
    final uri = Uri.parse('$baseUrl/api/admin/drivers/');
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(response, fallbackMessage: 'Failed to create driver');
  }

  /// Create a seller account and active restaurant from the admin dashboard.
  Future<Map<String, dynamic>> createRestaurant(
    Map<String, dynamic> payload,
  ) async {
    final uri = Uri.parse('$baseUrl/api/admin/restaurants/');
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to create restaurant',
    );
  }

  /// Create an account with one application role.
  ///
  /// This endpoint does not create a customer, seller, or restaurant profile.
  Future<Map<String, dynamic>> createUser(Map<String, dynamic> payload) async {
    final uri = Uri.parse('$baseUrl/api/admin/users/');
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(response, fallbackMessage: 'Failed to create user');
  }

  /// Change an existing user's password and revoke their refresh sessions.
  Future<Map<String, dynamic>> resetUserPassword({
    required int userId,
    required String password,
  }) async {
    final uri = Uri.parse('$baseUrl/api/admin/users/$userId/password/');
    final response = await _client.patch(
      uri,
      headers: _headers,
      body: jsonEncode({'password': password}),
    );

    if (response.statusCode == 200) {
      if (response.body.trim().isEmpty) return const {};
      final decoded = jsonDecode(response.body);
      return decoded is Map<String, dynamic> ? decoded : const {};
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(response, fallbackMessage: 'Failed to reset password');
  }

  /// Update a driver's admin status.
  /// [status] should be "APPROVED", "REJECTED", or "SUSPENDED".
  Future<void> updateDriverStatus(
    int driverId, {
    required String status,
    String? notes,
  }) async {
    final uri = Uri.parse(
      '$baseUrl/api/admin/drivers/$driverId/update-status/',
    );
    final payload = <String, dynamic>{'status': status};
    if (notes != null) payload['notes'] = notes;

    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) return;
    if (response.statusCode == 401) _throwUnauthorized();
    String detail = 'Failed to update driver status';
    try {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      if (body['detail'] != null) detail = body['detail'].toString();
    } catch (_) {}
    throw ApiException(detail, response.statusCode);
  }

  /// Activate a restaurant so it appears to customers and accepts orders.
  ///
  /// The endpoint intentionally returns an empty 200 response. Do not decode
  /// the response body here; callers refetch the restaurant after the action.
  Future<void> activateRestaurant(int restaurantId) {
    return _postRestaurantStatusAction(
      restaurantId: restaurantId,
      action: 'activate',
    );
  }

  /// Deactivate a restaurant so it is hidden from discovery and new checkout.
  /// Existing orders and the seller account are not changed.
  ///
  /// The endpoint intentionally returns an empty 200 response. Do not decode
  /// the response body here; callers refetch the restaurant after the action.
  Future<void> deactivateRestaurant(int restaurantId) {
    return _postRestaurantStatusAction(
      restaurantId: restaurantId,
      action: 'deactivate',
    );
  }

  Future<void> _postRestaurantStatusAction({
    required int restaurantId,
    required String action,
  }) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/restaurants/$restaurantId/$action/'),
      headers: _headers,
    );

    if (response.statusCode == 200) return;
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: action == 'activate'
          ? 'Failed to activate restaurant'
          : 'Failed to deactivate restaurant',
    );
  }

  /// Fetch the paginated admin driver collection.
  ///
  /// The `id` in each result is the driver user's id. `profile_id` is kept in
  /// the response for callers that need the DriverProfile primary key.
  Future<PaginatedResponse<DriverWithLocation>> getAdminDrivers({
    int? page,
    String? search,
    String? status,
    bool? isOnline,
    int? countryId,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (status != null && status.trim().isNotEmpty) {
      params['status'] = status.trim().toUpperCase();
    }
    if (isOnline != null) params['is_online'] = '$isOnline';
    if (countryId != null) params['country_id'] = '$countryId';

    final uri = Uri.parse(
      '$baseUrl/api/admin/drivers/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        final results = decoded
            .whereType<Map>()
            .map(
              (item) =>
                  DriverWithLocation.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList();
        return PaginatedResponse(
          count: results.length,
          next: null,
          previous: null,
          results: results,
          rawResponse: decoded,
        );
      }
      if (decoded is! Map) {
        throw const FormatException('Unexpected admin driver response shape');
      }
      return PaginatedResponse.fromJson(
        Map<String, dynamic>.from(decoded),
        DriverWithLocation.fromJson,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load admin drivers',
    );
  }

  /// Fetch a single admin driver by the driver user's id.
  Future<DriverProfile> getAdminDriver(int userId) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/admin/drivers/$userId/'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return DriverProfile.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load admin driver',
    );
  }

  /// Fetch the paginated admin restaurant collection.
  Future<PaginatedResponse<HomeRestaurant>> getAdminRestaurants({
    int? page,
    String? search,
    String? status,
    String? storeType,
    int? countryId,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (status != null && status.trim().isNotEmpty) {
      params['status'] = status.trim().toUpperCase();
    }
    if (storeType != null && storeType.trim().isNotEmpty) {
      params['store_type'] = storeType.trim().toUpperCase();
    }
    if (countryId != null) params['country_id'] = '$countryId';

    final uri = Uri.parse(
      '$baseUrl/api/admin/restaurants/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        final results = decoded
            .whereType<Map>()
            .map(
              (item) =>
                  HomeRestaurant.fromJson(Map<String, dynamic>.from(item)),
            )
            .toList();
        return PaginatedResponse(
          count: results.length,
          next: null,
          previous: null,
          results: results,
          rawResponse: decoded,
        );
      }
      if (decoded is! Map) {
        throw const FormatException(
          'Unexpected admin restaurant response shape',
        );
      }
      return PaginatedResponse.fromJson(
        Map<String, dynamic>.from(decoded),
        HomeRestaurant.fromJson,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load admin restaurants',
    );
  }

  /// Fetch a single admin restaurant by its restaurant id.
  Future<HomeRestaurant> getAdminRestaurant(int restaurantId) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/admin/restaurants/$restaurantId/'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return HomeRestaurant.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load admin restaurant',
    );
  }

  /// Update store_type and min_order_amount on an admin restaurant.
  Future<HomeRestaurant> updateRestaurantStoreSettings(
    int restaurantId, {
    required String storeType,
    required String minOrderAmount,
  }) async {
    final response = await _client.patch(
      Uri.parse('$baseUrl/api/admin/restaurants/$restaurantId/'),
      headers: _headers,
      body: jsonEncode({
        'restaurant': {
          'store_type': storeType.trim().toUpperCase(),
          'min_order_amount': minOrderAmount.trim(),
        },
      }),
    );

    if (response.statusCode == 200) {
      return HomeRestaurant.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to update store settings',
    );
  }

  PaginatedResponse<T> _parsePaginatedPayload<T>(
    dynamic decoded,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (decoded is Map) {
      final map = Map<String, dynamic>.from(decoded);
      final rawItems = map['results'] as List<dynamic>? ?? const [];
      final items = rawItems
          .whereType<Map>()
          .map((e) => fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);
      final rawCount = map['count'];
      final count = rawCount is num
          ? rawCount.toInt()
          : int.tryParse(rawCount?.toString() ?? '') ?? items.length;
      final nextRaw = map['next']?.toString().trim();
      final prevRaw = map['previous']?.toString().trim();
      return PaginatedResponse<T>(
        count: count,
        next: (nextRaw == null || nextRaw.isEmpty) ? null : nextRaw,
        previous: (prevRaw == null || prevRaw.isEmpty) ? null : prevRaw,
        results: items,
        rawResponse: map,
      );
    }
    if (decoded is List) {
      final items = decoded
          .whereType<Map>()
          .map((e) => fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);
      return PaginatedResponse<T>(count: items.length, results: items);
    }
    return PaginatedResponse<T>(count: 0, results: const []);
  }

  Future<List<T>> _collectAllPages<T>(
    Future<PaginatedResponse<T>> Function(int page) fetchPage,
  ) async {
    final all = <T>[];
    var page = 1;
    while (page <= 50) {
      final pageData = await fetchPage(page);
      if (pageData.results.isEmpty) break;
      all.addAll(pageData.results);
      if (!pageData.hasNext) break;
      page++;
    }
    return List<T>.unmodifiable(all);
  }

  // ─── Monthly PDF Exports ──────────────────────────────────────

  Future<PaginatedResponse<MonthlyStoreExport>> getMonthlyStoreExportsPage({
    int? restaurantId,
    int? year,
    int? month,
    String? storeType,
    int page = 1,
  }) async {
    final params = <String, String>{};
    if (restaurantId != null) params['restaurant_id'] = '$restaurantId';
    if (year != null) params['year'] = '$year';
    if (month != null) params['month'] = '$month';
    if (storeType != null && storeType.trim().isNotEmpty) {
      params['store_type'] = storeType.trim().toUpperCase();
    }
    if (page > 1) params['page'] = '$page';

    final uri = Uri.parse(
      '$baseUrl/api/admin/exports/monthly/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return _parsePaginatedPayload(
        jsonDecode(response.body),
        MonthlyStoreExport.fromJson,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load monthly exports',
    );
  }

  Future<List<MonthlyStoreExport>> getMonthlyStoreExports({
    int? restaurantId,
    int? year,
    int? month,
    String? storeType,
  }) {
    return _collectAllPages(
      (page) => getMonthlyStoreExportsPage(
        restaurantId: restaurantId,
        year: year,
        month: month,
        storeType: storeType,
        page: page,
      ),
    );
  }

  Future<AdminMonthlyGenerateResult> generateMonthlyStoreExports({
    int? year,
    int? month,
    int? restaurantId,
    bool force = false,
  }) async {
    final payload = <String, dynamic>{if (force) 'force': true};
    if (year != null && month != null) {
      payload['year'] = year;
      payload['month'] = month;
    }
    if (restaurantId != null) {
      payload['restaurant_id'] = restaurantId;
    }

    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/exports/monthly/generate/'),
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      return AdminMonthlyGenerateResult.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to generate monthly exports',
    );
  }

  // ─── Gift Cards Admin ─────────────────────────────────────────

  Future<PaginatedResponse<AdminGiftCard>> getAdminGiftCardsPage({
    String? search,
    String? status,
    int page = 1,
  }) async {
    final params = <String, String>{};
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (status != null && status.trim().isNotEmpty) {
      params['status'] = status.trim().toUpperCase();
    }
    if (page > 1) params['page'] = '$page';

    final uri = Uri.parse(
      '$baseUrl/api/admin/gift-cards/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return _parsePaginatedPayload(
        jsonDecode(response.body),
        AdminGiftCard.fromJson,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load gift cards',
    );
  }

  Future<List<AdminGiftCard>> getAdminGiftCards({
    String? search,
    String? status,
  }) {
    return _collectAllPages(
      (page) =>
          getAdminGiftCardsPage(search: search, status: status, page: page),
    );
  }

  Future<AdminGiftCard> getAdminGiftCardDetail(int giftCardId) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/gift-cards/$giftCardId/'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return AdminGiftCard.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load gift card detail',
    );
  }

  Future<AdminGiftCardIssueResult> issueAdminGiftCard({
    required String amount,
    String currency = 'EUR',
    int? ownedBy,
    DateTime? expiresAt,
  }) async {
    final payload = <String, dynamic>{
      'amount': amount.trim(),
      'currency': currency.trim().toUpperCase(),
      'owned_by': ?ownedBy,
      'expires_at': ?expiresAt?.toUtc().toIso8601String(),
    };

    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/gift-cards/issue/'),
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return AdminGiftCardIssueResult.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to issue gift card',
    );
  }

  Future<AdminGiftCardOperationResult> adjustAdminGiftCard(
    int giftCardId, {
    required String deltaAmount,
    required String reason,
  }) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/gift-cards/$giftCardId/adjust/'),
      headers: _headers,
      body: jsonEncode({
        'delta_amount': deltaAmount.trim(),
        'reason': reason.trim(),
      }),
    );

    if (response.statusCode == 200) {
      return AdminGiftCardOperationResult.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to adjust gift card',
    );
  }

  Future<AdminGiftCardOperationResult> voidAdminGiftCard(
    int giftCardId, {
    String? reason,
  }) async {
    final normalizedReason = reason?.trim();
    final payload = <String, dynamic>{
      'reason': ?(normalizedReason == null || normalizedReason.isEmpty
          ? null
          : normalizedReason),
    };
    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/gift-cards/$giftCardId/void/'),
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      return AdminGiftCardOperationResult.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to void gift card',
    );
  }

  /// Fetch the driver verification queue with full profile details.
  Future<PaginatedResponse<DriverProfile>> getVerificationQueue({
    int? page,
    int? countryId,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (countryId != null) params['country_id'] = '$countryId';

    final uri = Uri.parse(
      '$baseUrl/api/admin/drivers/verification-queue/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);

    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return _parseVerificationQueueResponse(decoded);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException(
        'Failed to load verification queue',
        response.statusCode,
      );
    }
  }

  PaginatedResponse<DriverProfile> _parseVerificationQueueResponse(
    dynamic decoded,
  ) {
    final page = _extractVerificationQueuePage(decoded);
    return PaginatedResponse(
      count: _asInt(page.count) ?? page.results.length,
      next: _asNullableString(page.next),
      previous: _asNullableString(page.previous),
      results: page.results,
      rawResponse: page.rawResponse,
    );
  }

  _VerificationQueuePage _extractVerificationQueuePage(
    dynamic decoded, {
    Object? rawResponse,
  }) {
    final response = rawResponse ?? decoded;

    if (decoded is List) {
      final results = _asDriverProfiles(decoded);
      return _VerificationQueuePage(
        count: results.length,
        next: null,
        previous: null,
        results: results,
        rawResponse: response,
      );
    }

    if (decoded is! Map) {
      throw const FormatException(
        'Unexpected verification queue response type',
      );
    }

    final json = Map<String, dynamic>.from(decoded);
    final nestedData = json['data'];

    if (nestedData is Map) {
      final nestedMap = Map<String, dynamic>.from(nestedData);
      if (nestedMap['results'] is List) {
        return _extractVerificationQueuePage(nestedMap, rawResponse: response);
      }
    }

    final listCandidate =
        json['results'] ??
        json['items'] ??
        json['drivers'] ??
        json['queue'] ??
        (nestedData is List ? nestedData : null);

    if (listCandidate is List) {
      final results = _asDriverProfiles(listCandidate);
      return _VerificationQueuePage(
        count: json['count'],
        next: json['next'],
        previous: json['previous'],
        results: results,
        rawResponse: response,
      );
    }

    if (_looksLikeDriverProfile(json)) {
      return _VerificationQueuePage(
        count: 1,
        next: null,
        previous: null,
        results: [DriverProfile.fromJson(json)],
        rawResponse: response,
      );
    }

    throw const FormatException('Unexpected verification queue response shape');
  }

  List<DriverProfile> _asDriverProfiles(List<dynamic> raw) {
    return raw
        .whereType<Map>()
        .map((item) => DriverProfile.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  bool _looksLikeDriverProfile(Map<String, dynamic> json) {
    return json.containsKey('id') ||
        json.containsKey('driver_id') ||
        json.containsKey('name') ||
        json.containsKey('driver_name') ||
        json.containsKey('driver');
  }

  int? _asInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '');
  }

  String? _asNullableString(dynamic value) {
    final text = value?.toString();
    if (text == null || text.isEmpty || text == 'null') return null;
    return text;
  }

  Future<HomeResponse> getHome({
    int? countryId,
    bool? driverOnline,
    String? driverSearch,
    String? driverStatus,
    int? driversPage,
    int? driversPageSize,
    String? orderType,
    String? ordersFrom,
    String? ordersTo,
    int? pendingDriversPage,
    int? pendingDriversPageSize,
    int? pendingRestaurantsPage,
    int? pendingRestaurantsPageSize,
    String? restaurantSearch,
    String? restaurantStatus,
    int? restaurantsPage,
    int? restaurantsPageSize,
  }) async {
    final params = <String, String>{};

    if (countryId != null) params['country_id'] = '$countryId';
    if (driverOnline != null) params['driver_online'] = '$driverOnline';
    if (driverSearch != null) params['driver_search'] = driverSearch;
    if (driverStatus != null) params['driver_status'] = driverStatus;
    if (driversPage != null) params['drivers_page'] = '$driversPage';
    if (driversPageSize != null) {
      params['drivers_page_size'] = '$driversPageSize';
    }
    if (orderType != null) params['order_type'] = orderType;
    if (ordersFrom != null) params['orders_from'] = ordersFrom;
    if (ordersTo != null) params['orders_to'] = ordersTo;
    if (pendingDriversPage != null) {
      params['pending_drivers_page'] = '$pendingDriversPage';
    }
    if (pendingDriversPageSize != null) {
      params['pending_drivers_page_size'] = '$pendingDriversPageSize';
    }
    if (pendingRestaurantsPage != null) {
      params['pending_restaurants_page'] = '$pendingRestaurantsPage';
    }
    if (pendingRestaurantsPageSize != null) {
      params['pending_restaurants_page_size'] = '$pendingRestaurantsPageSize';
    }
    if (restaurantSearch != null) {
      params['restaurant_search'] = restaurantSearch;
    }
    if (restaurantStatus != null) {
      params['restaurant_status'] = restaurantStatus;
    }
    if (restaurantsPage != null) {
      params['restaurants_page'] = '$restaurantsPage';
    }
    if (restaurantsPageSize != null) {
      params['restaurants_page_size'] = '$restaurantsPageSize';
    }

    final uri = Uri.parse(
      '$baseUrl/api/admin/home/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);

    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return HomeResponse.fromJson(json);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException('Failed to load dashboard data', response.statusCode);
    }
  }

  // ─── Support Tickets ──────────────────────────────────────────

  Future<PaginatedResponse<AdminOrder>> getAdminOrders({
    int? page,
    int? countryId,
    String? search,
    String? status,
    String? orderType,
    String? fulfillmentType,
    String? storeType,
    String? from,
    String? to,
    int? customerId,
    int? driverId,
    int? restaurantId,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (countryId != null) params['country_id'] = '$countryId';
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (status != null && status.trim().isNotEmpty) {
      params['status'] = status.trim();
    }
    if (orderType != null && orderType.trim().isNotEmpty) {
      params['order_type'] = orderType.trim();
    }
    if (fulfillmentType != null && fulfillmentType.trim().isNotEmpty) {
      params['fulfillment_type'] = fulfillmentType.trim().toUpperCase();
    }
    if (storeType != null && storeType.trim().isNotEmpty) {
      params['store_type'] = storeType.trim().toUpperCase();
    }
    if (from != null && from.trim().isNotEmpty) params['from_'] = from.trim();
    if (to != null && to.trim().isNotEmpty) params['to'] = to.trim();
    if (customerId != null) params['customer_id'] = '$customerId';
    if (driverId != null) params['driver_id'] = '$driverId';
    if (restaurantId != null) params['restaurant_id'] = '$restaurantId';

    final uri = Uri.parse(
      '$baseUrl/api/admin/orders/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);

    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PaginatedResponse.fromJson(json, AdminOrder.fromJson);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(response, fallbackMessage: 'Failed to load orders');
    }
  }

  Future<AdminOrder> getAdminOrder(int orderId) async {
    final uri = Uri.parse('$baseUrl/api/admin/orders/$orderId/');
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return AdminOrder.fromJson(json);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(response, fallbackMessage: 'Failed to load order');
    }
  }

  Future<PaginatedResponse<OrderStatusHistory>> getOrderStatusHistory(
    int orderId, {
    int? page,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';

    final uri = Uri.parse(
      '$baseUrl/api/admin/orders/$orderId/status-history/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);

    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PaginatedResponse.fromJson(json, OrderStatusHistory.fromJson);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to load order status history',
      );
    }
  }

  // ─── Pricing policies ──────────────────────────────────────────

  Future<PaginatedResponse<PricingPolicy>> getPricingPolicies({
    int? page,
    String? search,
    String? scope,
    int? countryId,
    int? cityId,
    String? orderType,
    String? vehicleType,
    bool? isActive,
    String? currency,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (scope != null && scope.trim().isNotEmpty) {
      params['scope'] = scope.trim().toUpperCase();
    }
    if (countryId != null) params['country_id'] = '$countryId';
    if (cityId != null) params['city_id'] = '$cityId';
    if (orderType != null && orderType.trim().isNotEmpty) {
      params['order_type'] = orderType.trim().toUpperCase();
    }
    if (vehicleType != null && vehicleType.trim().isNotEmpty) {
      params['vehicle_type'] = vehicleType.trim().toUpperCase();
    }
    if (isActive != null) params['is_active'] = '$isActive';
    if (currency != null && currency.trim().isNotEmpty) {
      params['currency'] = currency.trim().toUpperCase();
    }

    final uri = Uri.parse(
      '$baseUrl/api/admin/pricing-policies/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);

    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PaginatedResponse.fromJson(json, PricingPolicy.fromJson);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to load pricing policies',
      );
    }
  }

  Future<PricingPolicy> getPricingPolicy(int policyId) async {
    final uri = Uri.parse('$baseUrl/api/admin/pricing-policies/$policyId/');
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return PricingPolicy.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to load pricing policy',
      );
    }
  }

  Future<PricingPolicy> createPricingPolicy(
    Map<String, dynamic> payload,
  ) async {
    final uri = Uri.parse('$baseUrl/api/admin/pricing-policies/');
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return PricingPolicy.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to create pricing policy',
      );
    }
  }

  Future<PricingPolicy> patchPricingPolicy(
    int policyId,
    Map<String, dynamic> payload,
  ) async {
    final uri = Uri.parse('$baseUrl/api/admin/pricing-policies/$policyId/');
    final response = await _client.patch(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      return PricingPolicy.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to update pricing policy',
      );
    }
  }

  Future<PricingPolicy> putPricingPolicy(
    int policyId,
    Map<String, dynamic> payload,
  ) async {
    final uri = Uri.parse('$baseUrl/api/admin/pricing-policies/$policyId/');
    final response = await _client.put(
      uri,
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      return PricingPolicy.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to replace pricing policy',
      );
    }
  }

  Future<void> deletePricingPolicy(int policyId) async {
    final uri = Uri.parse('$baseUrl/api/admin/pricing-policies/$policyId/');
    final response = await _client.delete(uri, headers: _headers);

    if (response.statusCode == 204 || response.statusCode == 200) return;
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to delete pricing policy',
    );
  }

  Future<PaginatedResponse<AdminCountry>> getAdminCountries({
    int? page,
    String? search,
    bool? isActive,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (isActive != null) params['is_active'] = '$isActive';

    final uri = Uri.parse(
      '$baseUrl/api/admin/countries/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PaginatedResponse.fromJson(json, AdminCountry.fromJson);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(
        response,
        fallbackMessage: 'Failed to load countries',
      );
    }
  }

  Future<PaginatedResponse<AdminCity>> getAdminCities({
    int? page,
    int? countryId,
    String? countryIsoCode,
    String? search,
    bool? isActive,
  }) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (countryId != null) params['country_id'] = '$countryId';
    if (countryIsoCode != null && countryIsoCode.trim().isNotEmpty) {
      params['country_iso_code'] = countryIsoCode.trim();
    }
    if (search != null && search.trim().isNotEmpty) {
      params['search'] = search.trim();
    }
    if (isActive != null) params['is_active'] = '$isActive';

    final uri = Uri.parse(
      '$baseUrl/api/admin/cities/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return PaginatedResponse.fromJson(json, AdminCity.fromJson);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw _apiException(response, fallbackMessage: 'Failed to load cities');
    }
  }

  Future<Map<String, dynamic>> getTickets({int? page, int? countryId}) async {
    final params = <String, String>{};
    if (page != null) params['page'] = '$page';
    if (countryId != null) params['country_id'] = '$countryId';

    final uri = Uri.parse(
      '$baseUrl/api/admin/support/tickets/',
    ).replace(queryParameters: params.isNotEmpty ? params : null);

    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException('Failed to load tickets', response.statusCode);
    }
  }

  Future<SupportTicket> getTicket(int ticketId) async {
    final uri = Uri.parse('$baseUrl/api/admin/support/tickets/$ticketId/');
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return SupportTicket.fromJson(json);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException('Failed to load ticket', response.statusCode);
    }
  }

  Future<SupportTicket> updateTicket(
    int ticketId, {
    String? status,
    String? priority,
    int? assignedToId,
  }) async {
    final body = <String, dynamic>{};
    if (status != null) body['status'] = status;
    if (priority != null) body['priority'] = priority;
    if (assignedToId != null) body['assigned_to_id'] = assignedToId;

    final uri = Uri.parse('$baseUrl/api/admin/support/tickets/$ticketId/');
    final response = await _client.patch(
      uri,
      headers: _headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return SupportTicket.fromJson(json);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException('Failed to update ticket', response.statusCode);
    }
  }

  Future<TicketMessage> addTicketMessage(
    int ticketId, {
    required String body,
  }) async {
    final uri = Uri.parse(
      '$baseUrl/api/admin/support/tickets/$ticketId/messages/',
    );
    final response = await _client.post(
      uri,
      headers: _headers,
      body: jsonEncode({'body': body}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return TicketMessage.fromJson(json);
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException('Failed to send message', response.statusCode);
    }
  }

  /// Creates a support ticket and its initial message atomically.
  ///
  /// The backend owns the ticket/message transaction. The initial message is
  /// therefore sent in this request and must not be posted again through
  /// [addTicketMessage].
  Future<SupportTicket> createAdminSupportTicket({
    required String subject,
    required String category,
    required String priority,
    required Map<String, dynamic>? target,
    int? relatedOrderId,
    required int recipientUserId,
    required String body,
    List<Map<String, String>> attachments = const [],
    required String idempotencyKey,
  }) async {
    final payload = <String, dynamic>{
      'subject': subject,
      'category': category,
      'priority': priority,
      'target': target,
      'recipient_user_id': recipientUserId,
      'body': body,
      'attachments': attachments,
      'idempotency_key': idempotencyKey,
    };
    if (relatedOrderId != null) {
      payload['related_order_id'] = relatedOrderId;
    }

    final response = await _client.post(
      Uri.parse('$baseUrl/api/admin/support/tickets/'),
      headers: _headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return SupportTicket.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to create support ticket',
    );
  }

  // ─── User Profile ─────────────────────────────────────────────

  Future<Map<String, dynamic>> getMe() async {
    final uri = Uri.parse('$baseUrl/api/me/');
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else if (response.statusCode == 401) {
      _throwUnauthorized();
    } else {
      throw ApiException('Failed to load profile', response.statusCode);
    }
  }

  /// Register the authenticated device/browser with the backend FCM registry.
  Future<void> registerDeviceToken({
    required String token,
    String? deviceType,
  }) async {
    final body = <String, dynamic>{'token': token};
    if (deviceType != null && deviceType.trim().isNotEmpty) {
      body['device_type'] = deviceType.trim();
    }

    final response = await _client.post(
      Uri.parse('$baseUrl/api/notifications/device'),
      headers: _headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) return;
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to register notification device',
    );
  }

  /// Returns the authenticated admin's notifications. The backend contract
  /// intentionally returns a plain array; accepting a `results` envelope as
  /// well keeps the client tolerant of standard pagination middleware.
  Future<List<AppNotification>> getNotifications() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/notifications'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final items = decoded is List
          ? decoded
          : decoded is Map
          ? decoded['results'] as List? ?? const []
          : const [];
      return items
          .whereType<Map>()
          .map(
            (item) => AppNotification.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList(growable: false);
    }
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to load notifications',
    );
  }

  Future<void> updateNotificationRead(
    int notificationId, {
    required bool isRead,
  }) async {
    final response = await _client.patch(
      Uri.parse('$baseUrl/api/notifications/$notificationId'),
      headers: _headers,
      body: jsonEncode({'is_read': isRead}),
    );

    if (response.statusCode == 200 || response.statusCode == 204) return;
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to update notification',
    );
  }

  Future<void> deleteNotification(int notificationId) async {
    final response = await _client.delete(
      Uri.parse('$baseUrl/api/notifications/$notificationId'),
      headers: _headers,
    );

    if (response.statusCode == 200 || response.statusCode == 204) return;
    if (response.statusCode == 401) _throwUnauthorized();
    throw _apiException(
      response,
      fallbackMessage: 'Failed to delete notification',
    );
  }

  // ─── Restaurant ──────────────────────────────────────────────

  Future<Map<String, dynamic>> getRestaurant(int id) async {
    final uri = Uri.parse('$baseUrl/api/customer/restaurants/$id/');
    final response = await _client.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw ApiException('Failed to load restaurant', response.statusCode);
    }
  }

  void dispose() {
    _client.close();
  }
}

class _VerificationQueuePage {
  final dynamic count;
  final dynamic next;
  final dynamic previous;
  final List<DriverProfile> results;
  final Object? rawResponse;

  const _VerificationQueuePage({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
    this.rawResponse,
  });
}

class ApiException implements Exception {
  final String message;
  final int statusCode;
  final Map<String, String> fieldErrors;
  final String? code;

  const ApiException(
    this.message,
    this.statusCode, {
    this.fieldErrors = const {},
    this.code,
  });

  @override
  String toString() => 'ApiException($statusCode): $message';
}
