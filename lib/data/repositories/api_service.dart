import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/patient.dart';
import '../models/branch.dart';
import '../models/treatment.dart';

class ApiService {
  static const String baseUrl = "https://flutter-amr.noviindus.in/api/";
  String? _token;

  // Save token in memory + SharedPreferences
  Future<void> setToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
  }

  // Load token from memory or SharedPreferences
  Future<String?> loadToken() async {
    if (_token != null) return _token;
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString("token");
    return _token;
  }

  // Build headers
  Future<Map<String, String>> _headers() async {
    final token = await loadToken();
    final headers = {"Accept": "application/json"};
    if (token != null && token.isNotEmpty) {
      headers["Authorization"] = "Bearer $token";
    }
    return headers;
  }

  // 🔹 LOGIN
  Future<Map<String, dynamic>> login(String username, String password) async {
    final uri = Uri.parse("${baseUrl}Login");
    final response = await http.post(
      uri,
      body: {"username": username, "password": password}, // form-data
    );

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      print("✅ Login response: $body");
      return body;
    } else {
      print("❌ Login failed: ${response.body}");
      throw Exception("Login failed: ${response.body}");
    }
  }

  // 🔹 PATIENT LIST


  
  // ✅ Register Patient
  Future<Map<String, dynamic>> registerPatient(Map<String, String> payload) async {
    final url = Uri.parse("${baseUrl}PatientUpdate");
    final res = await http.post(url, body: payload, headers: await _headers());
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Failed to register patient: ${res.body}");
    }
  }
// ✅ Patients List
Future<List<dynamic>> patientList() async {
  final url = Uri.parse("${baseUrl}PatientList");
  final res = await http.get(url, headers: await _headers());

  if (res.statusCode == 200) {
    final body = jsonDecode(res.body);

    // if API wraps data inside a key
    if (body is Map<String, dynamic>) {
      if (body['data'] is List) {
        return body['data'];
      }
      if (body['patients'] is List) {
        return body['patients'];
      }
      return [];
    }

    // if API directly sends a list
    if (body is List) {
      return body;
    }
  }

  return [];
}

Future<List<dynamic>> branchList() async {
  final url = Uri.parse("${baseUrl}BranchList");
  final res = await http.get(url, headers: await _headers());

  if (res.statusCode == 200) {
    final body = jsonDecode(res.body);

    if (body is Map<String, dynamic>) {
      if (body['data'] is List) {
        return body['data'];
      }
      if (body['branches'] is List) {
        return body['branches'];
      }
      return [];
    }

    if (body is List) {
      return body;
    }
  }
  return [];
}

Future<List<dynamic>> treatmentList() async {
  final url = Uri.parse("${baseUrl}TreatmentList");
  final res = await http.get(url, headers: await _headers());

  if (res.statusCode == 200) {
    final body = jsonDecode(res.body);

    if (body is Map<String, dynamic>) {
      if (body['data'] is List) {
        return body['data'];
      }
      if (body['treatments'] is List) {
        return body['treatments'];
      }
      return [];
    }

    if (body is List) {
      return body;
    }
  }
  return [];
}

  

}
