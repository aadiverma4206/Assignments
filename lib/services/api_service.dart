import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:3000";
  // Emulator -> 10.0.2.2
  // Real device -> http://YOUR_PC_IP:3000

  // ================= REGISTER =================
  static Future<String> addUser(
      String name, String email, String password) async {

    final response = await http.post(
      Uri.parse("$baseUrl/users"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password
      }),
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      return data["message"];
    } else {
      throw Exception(data["message"] ?? "Registration failed");
    }
  }

  // ================= LOGIN =================
  static Future<Map<String, dynamic>> loginUser(
      String email, String password) async {

    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      return data;
    } else {
      throw Exception(data["message"] ?? "Login failed");
    }
  }

  // ================= READ USERS =================
  static Future<List<dynamic>> getUsers() async {

    final response = await http.get(
      Uri.parse("$baseUrl/users"),
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      return data["data"];
    } else {
      throw Exception(data["message"] ?? "Failed to fetch users");
    }
  }

  // ================= UPDATE USER =================
  static Future<String> updateUser(
      int id, String name, String email) async {

    final response = await http.put(
      Uri.parse("$baseUrl/users/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email
      }),
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      return data["message"];
    } else {
      throw Exception(data["message"] ?? "Update failed");
    }
  }

  // ================= DELETE USER =================
  static Future<String> deleteUser(int id) async {

    final response = await http.delete(
      Uri.parse("$baseUrl/users/$id"),
    );

    final data = jsonDecode(response.body);

    if (data["success"] == true) {
      return data["message"];
    } else {
      throw Exception(data["message"] ?? "Delete failed");
    }
  }
}