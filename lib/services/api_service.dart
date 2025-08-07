import 'dart:convert';
import 'dart:io';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = ApiUrls.baseUrl;

  /// headers builder
  static Map<String, String> _buildHeaders({String? token}) {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Generic GET
  static Future<dynamic> get(String endpoint, {String? token}) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final headers = _buildHeaders(token: token);

    try {
      final response = await http.get(url, headers: headers);
      return _handleResponse(response);
    } catch (e) {
      throw ApiException("Network error: $e");
    }
  }

  /// Generic POST
  static Future<dynamic> post(String endpoint, Map<String, dynamic> data,
      {String? token}) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    print('Api----->$url');

    final headers = _buildHeaders(token: token);

    try {
      final response =
      await http.post(url, headers: headers, body: jsonEncode(data));
      return _handleResponse(response);
    } catch (e) {
      throw ApiException("Network error: $e");
    }
  }

  /// Generic PUT
  static Future<dynamic> put(String endpoint, Map<String, dynamic> data,
      {String? token}) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final headers = _buildHeaders(token: token);

    try {
      final response =
      await http.put(url, headers: headers, body: jsonEncode(data));
      return _handleResponse(response);
    } catch (e) {
      throw ApiException("Network error: $e");
    }
  }

  /// Generic DELETE
  static Future<dynamic> delete(String endpoint, {String? token}) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final headers = _buildHeaders(token: token);

    try {
      final response = await http.delete(url, headers: headers);
      return _handleResponse(response);
    } catch (e) {
      throw ApiException("Network error: $e");
    }
  }

  /// Multipart POST
  static Future<dynamic> postMultipart(
      String endpoint,
      Map<String, dynamic> data, {
        required Map<String, File> files,
        String? token,
      }) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    print('Api----->$url');
    final request = http.MultipartRequest('POST', url);

    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    // Add form fields
    data.forEach((key, value) {
      if (value != null) {
        request.fields[key] = value.toString();
      }
    });

    // Add files
    files.forEach((field, file) async {
      final fileStream = await http.MultipartFile.fromPath(field, file?.path ?? '');
      request.files.add(fileStream);
    });

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response);
    } catch (e) {
      throw ApiException("Network error: $e");
    }
  }


  /// Centralized response handler
  static dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    final body = response.body.isNotEmpty ? jsonDecode(response.body) : null;

    print(body);

    if (statusCode >= 200 && statusCode < 300) {
      return body;
    } else {
      final message = body?['detail'] ??
          body?['error'] ??
          'Something went wrong';

      throw ApiException(
        message ?? 'Something went wrong' ,
        statusCode: statusCode,
      );
    }
  }
}
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException($statusCode): $message';
}
