import 'dart:async';
import 'dart:convert';

import 'package:employee_app/utils/string_config.dart';
import 'package:http/http.dart' as http;

import '../models/employee_response.dart';

class EmployeeServices {
  Future<EmployeeResponse> getAllEmployees(int page) async {
    try {
      final response = await http.get(
          Uri.parse('${StringConfig.apiUrl}/employees?page=$page')).timeout(Duration(seconds: 15)
      );
      final decoded = jsonDecode(response.body);
      if (response.statusCode != 200) {
        throw Exception(decoded['message'] ?? "Server error");
      }
      if (decoded['status'] != true) {
        throw Exception(decoded['message'] ?? "Something went wrong");
      }
      return EmployeeResponse.fromJson(decoded['data']);
    } on TimeoutException catch (_) {
      throw Exception("Request timed out. Please try again.");
    } on http.ClientException catch (_) {
      throw Exception("Network error. Check your internet connection.");
    } on FormatException catch (_) {
      throw Exception("Invalid response format from server.");
    } catch (e) {
      throw Exception("Failed to load employees: $e");
    }
  }

  Future<EmployeeResponse> searchEmployees(String search, int page) async {
    try {
      final response = await http.get(Uri.parse('${StringConfig.apiUrl}/employees/search/$search?page=$page'));
      final decoded = jsonDecode(response.body);
      if (response.statusCode != 200) {
        throw Exception(decoded['message'] ?? "Server error");
      }
      if (decoded['status'] != true) {
        throw Exception(decoded['message'] ?? "Something went wrong");
      }
      return EmployeeResponse.fromJson(decoded['data']);
    } catch (e) {
      throw Exception("Failed to load employees: $e");
    }
  }
}