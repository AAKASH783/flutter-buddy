import 'dart:async';
import 'dart:convert';
import 'dart:io';
import '../core/buddy.dart';

/// A custom HTTP client for Flutter Buddy built with zero external packages.
class BuddyNetwork {
  static final HttpClient _client = HttpClient();
  
  /// Base URL for all requests.
  static String? baseUrl;

  /// Default timeout for requests.
  static Duration timeout = const Duration(seconds: 30);

  /// Interceptors for requests and responses.
  static final List<BuddyNetworkInterceptor> _interceptors = [];

  static void addInterceptor(BuddyNetworkInterceptor interceptor) {
    _interceptors.add(interceptor);
  }

  /// Performs a GET request.
  static Future<BuddyResponse> get(String path, {Map<String, String>? headers, Map<String, dynamic>? queryParams}) async {
    return _request('GET', path, headers: headers, queryParams: queryParams);
  }

  /// Performs a POST request.
  static Future<BuddyResponse> post(String path, {Map<String, String>? headers, dynamic body}) async {
    return _request('POST', path, headers: headers, body: body);
  }

  static Future<BuddyResponse> _request(
    String method, 
    String path, {
    Map<String, String>? headers, 
    Map<String, dynamic>? queryParams,
    dynamic body,
  }) async {
    try {
      Uri uri = Uri.parse('${baseUrl ?? ""}$path');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams.map((key, value) => MapEntry(key, value.toString())));
      }

      HttpClientRequest request = await _client.openUrl(method, uri).timeout(timeout);
      
      // Add default headers
      request.headers.set('Content-Type', 'application/json');
      headers?.forEach((key, value) => request.headers.set(key, value));

      // Intercept Request
      for (var interceptor in _interceptors) {
        interceptor.onRequest(request);
      }

      if (body != null) {
        request.add(utf8.encode(jsonEncode(body)));
      }

      HttpClientResponse response = await request.close();
      String responseBody = await response.transform(utf8.decoder).join();
      
      BuddyResponse buddyResponse = BuddyResponse(
        statusCode: response.statusCode,
        body: responseBody,
        headers: response.headers,
      );

      // Intercept Response
      for (var interceptor in _interceptors) {
        interceptor.onResponse(buddyResponse);
      }

      if (Buddy.config.enableLogs) {
        debugPrint('🌐 [BuddyNetwork] $method $uri -> ${response.statusCode}');
      }

      return buddyResponse;
    } catch (e) {
      if (Buddy.config.enableLogs) {
        debugPrint('❌ [BuddyNetwork] Error: $e');
      }
      rethrow;
    }
  }
}

/// A wrapper for HTTP responses.
class BuddyResponse {
  final int statusCode;
  final String body;
  final HttpHeaders headers;

  BuddyResponse({required this.statusCode, required this.body, required this.headers});

  dynamic get data => jsonDecode(body);
  bool get isSuccess => statusCode >= 200 && statusCode < 300;
}

/// Abstract class for network interceptors.
abstract class BuddyNetworkInterceptor {
  void onRequest(HttpClientRequest request) {}
  void onResponse(BuddyResponse response) {}
}

void debugPrint(String message) {
  // Simple print for debug
  print(message);
}
