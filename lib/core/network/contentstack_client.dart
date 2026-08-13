import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';

/// Thin wrapper around the Contentstack Delivery REST API.
///
/// We call the REST API directly with `http` rather than the official
/// Contentstack Dart SDK: that SDK pulls in `sqflite` for offline caching,
/// which has no Web implementation and needs extra native setup on desktop —
/// both of which are targets for this POC.
class ContentstackClient {
  ContentstackClient({http.Client? httpClient})
      : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  Future<List<Map<String, dynamic>>> getEntries(
    String contentTypeUid, {
    List<String> referenceFields = const [],
  }) async {
    final json = await _get(
      '/v3/content_types/$contentTypeUid/entries',
      referenceFields.isEmpty ? const {} : {'include[]': referenceFields},
    );
    return (json['entries'] as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>?> getSingleEntry(
    String contentTypeUid, {
    List<String> referenceFields = const [],
  }) async {
    final entries =
        await getEntries(contentTypeUid, referenceFields: referenceFields);
    return entries.isEmpty ? null : entries.first;
  }

  Future<Map<String, dynamic>> _get(
    String path,
    Map<String, List<String>> queryParams,
  ) async {
    final base = Uri.parse('${AppConfig.baseUrl}$path');
    final uri = base.replace(
      queryParameters: {
        'environment': [AppConfig.environment],
        ...queryParams,
      },
    );
    final response = await _httpClient.get(
      uri,
      headers: {
        'api_key': AppConfig.apiKey,
        'access_token': AppConfig.deliveryToken,
      },
    );

    if (response.statusCode != 200) {
      throw ContentstackException(
        'Contentstack request to $path failed '
        '(${response.statusCode}): ${response.body}',
      );
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}

class ContentstackException implements Exception {
  final String message;
  ContentstackException(this.message);

  @override
  String toString() => message;
}
