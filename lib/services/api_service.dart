import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants.dart';
import '../models/student_data.dart';
import '../models/user_session.dart';

class ApiService {
  static final Uri _baseUri = Uri.parse(kApiBaseUrl);

  static Future<UserSession> login({
    required String email,
    required String password,
  }) async {
    final body = await _post('login/', {
      'email': email,
      'password': password,
      'role': 'student',
    });
    return UserSession.fromJson(body, fallbackEmail: email);
  }

  static Future<StudentData> fetchStudent(UserSession session) async {
    final query = {
      if (session.id.isNotEmpty) 'student_id': session.id,
      if (session.email.isNotEmpty) 'email': session.email,
    };
    final body = await _get('students/', query);
    final records = _extractList(
      body,
    ).map((item) => StudentData(_normalizeItem(item))).toList();
    if (records.isEmpty) {
      throw Exception('No student record found');
    }
    return records.first;
  }

  static Future<dynamic> _get(String path, Map<String, String> query) async {
    final response = await http
        .get(_uri(path, query))
        .timeout(const Duration(seconds: 20));
    return _decodeResponse(response);
  }

  static Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> payload,
  ) async {
    final response = await http
        .post(
          _uri(path),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 20));
    final body = _decodeResponse(response);
    if (body is Map<String, dynamic>) {
      return body;
    }
    throw Exception('Unexpected server response');
  }

  static Uri _uri(String path, [Map<String, String>? query]) {
    final normalizedBasePath = _baseUri.path.endsWith('/')
        ? _baseUri.path
        : '${_baseUri.path}/';
    return _baseUri.replace(
      path: '$normalizedBasePath$path',
      queryParameters: query?.isEmpty ?? true ? null : query,
    );
  }

  static dynamic _decodeResponse(http.Response response) {
    dynamic body;
    try {
      body = response.body.isEmpty ? null : jsonDecode(response.body);
    } on FormatException {
      body = response.body;
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final message = body is Map
          ? body['error'] ?? body['details'] ?? body['message']
          : body;
      throw Exception(
        message?.toString().isNotEmpty == true
            ? message.toString()
            : 'Server returned status ${response.statusCode}',
      );
    }

    if (body is Map && body['success'] == false) {
      throw Exception(
        body['error']?.toString().isNotEmpty == true
            ? body['error'].toString()
            : 'Request failed',
      );
    }

    return body;
  }

  static List<dynamic> _extractList(dynamic body) {
    if (body is List) {
      return body;
    }
    if (body is Map<String, dynamic>) {
      for (final key in const ['students', 'classes', 'data', 'result']) {
        if (body[key] is List) {
          return body[key] as List<dynamic>;
        }
      }
      return [body];
    }
    return body == null ? [] : [body];
  }

  static Map<String, dynamic> _normalizeItem(dynamic item) {
    if (item is Map<String, dynamic>) {
      return item;
    }
    if (item is Map) {
      return Map<String, dynamic>.from(item);
    }
    return {'value': item?.toString() ?? ''};
  }
}
