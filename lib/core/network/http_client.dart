import 'dart:convert';

import 'package:http/http.dart' as http;

typedef Json = Map<String, dynamic>;

class HttpClient {
  final http.Client _client;
  final String baseUrl;
  final Duration timeOut;
  HttpClient({
    http.Client? client,
    this.baseUrl = "https://fakestoreapi.com",
    Duration? timeOut,
  }) : _client = client ?? http.Client(),
       timeOut = timeOut ?? const Duration(seconds: 15);

  Uri _uri(String path, [Map<String, dynamic>? query]) => Uri.parse(
    "$baseUrl$path",
  ).replace(queryParameters: query?.map((k, v) => MapEntry(k, '$v')));
  Future<http.Response> get(
    String path, {
    Map<String, String>? headers,
    Map<String, dynamic>? query,
  }) => _client.get(_uri(path, query), headers: headers).timeout(timeOut);

  Future<http.Response> post(
    String path, {
    Map<String, String>? headers,
    Object? body,
  }) {
    final h = {'Content-Type': 'application/json', ...?headers};
    final b = body is String ? body : jsonEncode(body);
    return _client.post(_uri(path), headers: h, body: b).timeout(timeOut);
  }
}
