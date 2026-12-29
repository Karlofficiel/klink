import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  String? accessToken;

  Uri _uri(String path) => Uri.parse('${ApiConfig.baseUrl}$path');

  Map<String, String> get _headers => <String, String>{
        'Content-Type': 'application/json',
        if (accessToken != null) 'Authorization': 'Bearer $accessToken',
      };

  Future<dynamic> get(String path) async {
    final http.Response response = await _client
        .get(_uri(path), headers: _headers)
        .timeout(ApiConfig.timeout);
    return _decode(response);
  }

  Future<dynamic> post(String path, {Map<String, dynamic>? body}) async {
    final http.Response response = await _client
        .post(
          _uri(path),
          headers: _headers,
          body: jsonEncode(body ?? <String, dynamic>{}),
        )
        .timeout(ApiConfig.timeout);
    return _decode(response);
  }

  Future<dynamic> put(String path, {Map<String, dynamic>? body}) async {
    final http.Response response = await _client
        .put(
          _uri(path),
          headers: _headers,
          body: jsonEncode(body ?? <String, dynamic>{}),
        )
        .timeout(ApiConfig.timeout);
    return _decode(response);
  }

  Future<void> delete(String path) async {
    final http.Response response = await _client
        .delete(_uri(path), headers: _headers)
        .timeout(ApiConfig.timeout);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
  }

  dynamic _decode(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('HTTP ${response.statusCode}: ${response.body}');
    }
    if (response.body.isEmpty) return null;
    return jsonDecode(response.body);
  }
}
