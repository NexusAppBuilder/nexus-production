import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_error.dart';
import 'token_store.dart';

/// Thin HTTP wrapper around the BFF.
///
/// Phase 1 skeleton: it attaches the bearer token, maps failures to
/// [ApiError], and leaves request signing/retries to later phases.
class ApiClient {
  ApiClient({
    required this.baseUri,
    required this.client,
    required this.tokens,
  });

  final Uri baseUri;
  final TokenStore tokens;
  final http.Client client;

  Uri resolve(String path, [Map<String, String>? query]) {
    final basePath = baseUri.path.endsWith('/')
        ? baseUri.path.substring(0, baseUri.path.length - 1)
        : baseUri.path;
    return baseUri.replace(path: '$basePath$path', queryParameters: query);
  }

  Future<http.Response> get(String path, {Map<String, String>? query}) {
    return _send('GET', path, query: query);
  }

  Future<http.Response> postJson(String path, Object body) {
    return _send('POST', path, body: body);
  }

  Future<http.Response> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Object? body,
  }) async {
    final request = http.Request(method, resolve(path, query));
    request.headers['Accept'] = 'application/json';
    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = jsonEncode(body);
    }
    final pair = await tokens.read();
    if (pair != null) {
      request.headers['Authorization'] = 'Bearer ${pair.accessToken}';
    }
    final streamed = await client.send(request);
    final response = await http.Response.fromStream(streamed);
    if (response.statusCode >= 400) {
      throw ApiError(
        statusCode: response.statusCode,
        code: _errorCode(response.body),
        message: response.reasonPhrase,
      );
    }
    return response;
  }

  String _errorCode(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final code = decoded['code'] ?? decoded['error'];
        if (code is String && code.isNotEmpty) {
          return code;
        }
      }
    } on FormatException {
      // Non-JSON error body: fall through to the generic code.
    }
    return 'unknown';
  }
}
