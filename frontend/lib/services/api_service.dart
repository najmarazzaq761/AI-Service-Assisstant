import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service_models.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000';

  Future<OrchestrationResponse> orchestrateService(String query, String language) async {
    final response = await http.post(
      Uri.parse('$baseUrl/orchestrate'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'user_id': 'user_123',
        'query': query,
        'language': language,
      }),
    );

    if (response.statusCode == 200) {
      return OrchestrationResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load orchestration response');
    }
  }

  Future<bool> registerUser(Map<String, dynamic> userData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register/user'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );
    return response.statusCode == 200;
  }

  Future<bool> registerProvider(Map<String, dynamic> providerData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register/provider'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(providerData),
    );
    return response.statusCode == 200;
  }

  Future<Map<String, dynamic>> login(String role, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login/$role'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );
      
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        String errorMsg = 'Login failed';
        try {
          final errorData = jsonDecode(response.body);
          if (errorData['detail'] != null) {
            errorMsg = errorData['detail'];
          }
        } catch (_) {}
        throw Exception('$errorMsg (Status Code: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  Future<AdminStats> getAdminStats() async {
    final response = await http.get(
      Uri.parse('$baseUrl/admin/dashboard'),
    );

    if (response.statusCode == 200) {
      return AdminStats.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load admin stats');
    }
  }
}
