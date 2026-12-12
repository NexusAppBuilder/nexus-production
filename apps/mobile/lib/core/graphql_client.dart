import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_error.dart';
import 'token_store.dart';

/// Minimal GraphQL-over-HTTP client for the BFF (`POST /graphql`).
///
/// Phase 1 skeleton: typed operations and codegen land with the first schema
/// (Phase 2). Until then callers pass plain documents and receive raw maps.
class GraphqlClient {
  GraphqlClient({
    required this.apiBase,
    required this.client,
    required this.tokens,
  });

  final Uri apiBase;
  final TokenStore tokens;
  final http.Client client;

  Future<Map<String, dynamic>> execute(
    String document, {
    Map<String, dynamic> variables = const {},
  }) async {
    final pair = await tokens.read();
    final response = await client.post(
      apiBase.replace(path: '${_trimmedPath(apiBase.path)}/graphql'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (pair != null) 'Authorization': 'Bearer ${pair.accessToken}',
      },
      body: jsonEncode({'query': document, 'variables': variables}),
    );

    Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(response.body);
      payload = decoded is Map<String, dynamic> ? decoded : const {};
    } on FormatException {
      throw ApiError(
        statusCode: response.statusCode,
        code: 'invalid_response',
        message: 'The server returned a non-JSON body.',
      );
    }

    final errors = payload['errors'];
    if (response.statusCode >= 400 || (errors is List && errors.isNotEmpty)) {
      throw ApiError(
        statusCode: response.statusCode,
        code: _firstErrorCode(errors),
        message: 'GraphQL request failed.',
      );
    }
    final data = payload['data'];
    return data is Map<String, dynamic> ? data : const {};
  }

  String _firstErrorCode(Object? errors) {
    if (errors is List && errors.isNotEmpty) {
      final first = errors.first;
      if (first is Map && first['extensions'] is Map) {
        final code = (first['extensions'] as Map)['code'];
        if (code is String && code.isNotEmpty) {
          return code;
        }
      }
    }
    return 'graphql_error';
  }

  String _trimmedPath(String path) =>
      path.endsWith('/') ? path.substring(0, path.length - 1) : path;
}
